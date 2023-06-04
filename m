From: =?utf-8?b?S3Jpc3RvZmZlciBLLiBGw7hsbGVzZGFs?= <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] azure: Fix ssh via Azure Bastion
Date: Sun, 04 Jun 2023 08:48:37 +0000
Message-ID: <235902.patch.c78293943cd6@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/c78293943cd683f6db9dad3f8f427c4d06d71112
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/virtualisation/azure.nix b/nixos/modules/virtualisation/azure.nix
index ef953b93dcc8..d028f3137e1b 100644
--- a/nixos/modules/virtualisation/azure.nix
+++ b/nixos/modules/virtualisation/azure.nix
@@ -50,6 +50,10 @@ in {
     services.openssh.settings.PasswordAuthentication = mkDefault false;
     services.openssh.settings.ClientAliveInterval = 180;
 
+    # Azure Bastion do not support nixos default Macs so need to add one
+    # that Azure support.
+    services.openssh.settings.Macs = lib.mkOptionDefault [ "hmac-sha2-512" ];
+
     # Force getting the hostname from Azure
     networking.hostName = mkDefault "";
 
