From: "Guido Witmond" <guido@witmond.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Set resolveconf to localhost only when the user does not specify any nameservers.
Date: Thu, 13 May 2021 15:09:44 +0000
Message-ID: <122843.patch.e0d222657dfc@nixpkgs.nixlore.dev>
In-Reply-To: <122843@nixpkgs.nixlore.dev>
References: <122843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122843/commits/e0d222657dfc4849c7f8e5508303276db9c6da80
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that when the user defines networking.nameservers and then enables services.bind
the user's nameservers are ignored. This violates the principle of least surprise.

This change sets the default only when the user does not specify any nameservers.
---
 nixos/modules/services/networking/bind.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 20eef2c3455b..5490c4c2c057 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -209,7 +209,8 @@ in
 
   config = mkIf cfg.enable {
 
-    networking.resolvconf.useLocalResolver = mkDefault true;
+    # Set resolver to default to local when the user does not specify nameservers.
+    networking.resolvconf.useLocalResolver = mkDefault config.networking.nameservers == [];
 
     users.users.${bindUser} =
       {
