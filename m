From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] azure: Do not allow password authentication over ssh
Date: Sun, 04 Jun 2023 08:48:36 +0000
Message-ID: <235902.patch.050653f4bdf9@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/050653f4bdf9bcf63eaa3cad7a0b47abb33b4938
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/azure.nix b/nixos/modules/virtualisation/azure.nix
index 2aac3213cf67..ef953b93dcc8 100644
--- a/nixos/modules/virtualisation/azure.nix
+++ b/nixos/modules/virtualisation/azure.nix
@@ -47,6 +47,7 @@ in {
     # Allow root logins only using the SSH key that the user specified
     # at instance creation time, ping client connections to avoid timeouts
     services.openssh.enable = true;
+    services.openssh.settings.PasswordAuthentication = mkDefault false;
     services.openssh.settings.ClientAliveInterval = 180;
 
     # Force getting the hostname from Azure
