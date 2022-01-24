From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos: Make system.build a submodule with freeformType
Date: Mon, 24 Jan 2022 12:42:16 +0000
Message-ID: <156503.patch.ccb85a53b6a4@nixpkgs.nixlore.dev>
In-Reply-To: <156503@nixpkgs.nixlore.dev>
References: <156503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156503/commits/ccb85a53b6a496984073227fd8c4d4c58889f421
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the values below it to be specified as options, while
remaining compatible with existing code.
---
 nixos/modules/system/build.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/build.nix b/nixos/modules/system/build.nix
index 1539e5b53b0c..58dc3f0d4113 100644
--- a/nixos/modules/system/build.nix
+++ b/nixos/modules/system/build.nix
@@ -6,12 +6,15 @@ in
   options = {
 
     system.build = mkOption {
-      internal = true;
       default = {};
-      type = with types; lazyAttrsOf (uniq unspecified);
       description = ''
         Attribute set of derivations used to set up the system.
       '';
+      type = types.submoduleWith {
+        modules = [{
+          freeformType = with types; lazyAttrsOf (uniq unspecified);
+        }];
+      };
     };
 
   };
