terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.41.0"
    }
  }
}
provider "azurerm" {
  features {}
  subscription_id = "5e4fafbb-ef69-4e17-8835-68030d81f758"
}
resource "azurerm_resource_group" "rg31" {
  name     = "rg25aug"
  location = "West Europe"
}
resource "azurerm_storage_account" "strg123" {
  name                     = "thellabaddawala832"
  resource_group_name      = azurerm_resource_group.rg31.name
  location                 = "west Europe"
  account_tier             = "Standard"
  account_replication_type = "GRS"

}
