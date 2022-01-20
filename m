From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos: Make system.build a submodule with freeformType
Date: Thu, 20 Jan 2022 14:13:09 +0000
Message-ID: <155883.patch.50e48a57c512@nixpkgs.nixlore.dev>
In-Reply-To: <155883@nixpkgs.nixlore.dev>
References: <155883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155883/commits/50e48a57c51252c5b1207101889e8fd29cb35f41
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
index a8fc5dc78be5..f7e2c8dfb1a4 100644
--- a/nixos/modules/system/build.nix
+++ b/nixos/modules/system/build.nix
@@ -6,12 +6,15 @@ in
   options = {
 
     system.build = mkOption {
-      internal = true;
       default = {};
-      type = types.lazyAttrsOf types.unspecified;
       description = ''
         Attribute set of derivations used to set up the system.
       '';
+      type = types.submoduleWith {
+        modules = [{
+          freeformType = types.lazyAttrsOf types.unspecified;
+        }];
+      };
     };
 
   };
