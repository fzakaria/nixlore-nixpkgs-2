From: "Ashlynn Anderson" <pea@pea.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/self-deploy: make nixAttribute nullable
Date: Fri, 04 Jun 2021 05:33:23 +0000
Message-ID: <125617.patch.bbad6bacf3fe@nixpkgs.nixlore.dev>
In-Reply-To: <125617@nixpkgs.nixlore.dev>
References: <125617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125617/commits/bbad6bacf3fe0145688857e991fdd9efd472feec
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows using a nix file that directly provides the derivation
---
 nixos/modules/services/system/self-deploy.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index 3c82ed4fc593..33d15e08f4aa 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -37,7 +37,9 @@ in
     };
 
     nixAttribute = lib.mkOption {
-      type = lib.types.str;
+      type = with lib.types; nullOr str;
+
+      default = null;
 
       description = ''
         Attribute of `nixFile` that builds the current system.
