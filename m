From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] azure: Remove PermitRootLogin, is set to default value
Date: Sun, 04 Jun 2023 08:48:35 +0000
Message-ID: <235902.patch.612e0b5bd3db@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/612e0b5bd3db46e03c0e83ed1a5ae1e3bae8df78
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/azure.nix b/nixos/modules/virtualisation/azure.nix
index 56b96c81c8fb..2aac3213cf67 100644
--- a/nixos/modules/virtualisation/azure.nix
+++ b/nixos/modules/virtualisation/azure.nix
@@ -47,7 +47,6 @@ in {
     # Allow root logins only using the SSH key that the user specified
     # at instance creation time, ping client connections to avoid timeouts
     services.openssh.enable = true;
-    services.openssh.settings.PermitRootLogin = "prohibit-password";
     services.openssh.settings.ClientAliveInterval = 180;
 
     # Force getting the hostname from Azure
