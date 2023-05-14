From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] flake.nix: Optimize modules.generic.nixpkgs when pkgs is legacyPackages
Date: Sun, 14 May 2023 22:11:21 +0000
Message-ID: <231940.patch.1fad67687540@nixpkgs.nixlore.dev>
In-Reply-To: <231940@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940/commits/1fad67687540b3965abdd006e48b67b9c231c515
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index 715c0c0b8dd7..f08f8ed3b6ee 100644
--- a/flake.nix
+++ b/flake.nix
@@ -75,7 +75,25 @@
       modules = {
         /* Modules that are not specific to any application of the module system. */
         generic = {
-          nixpkgs = ./pkgs/top-level/module/module.nix;
+          nixpkgs = {
+            imports = [
+              ./pkgs/top-level/module/module.nix
+            ];
+            config = {
+              _memoize = { pkgs, inputsSet, ... }:
+                let system = lib.systems.toLosslessStringMaybe inputsSet.hostPlatform.value.system;
+                in
+                if lib.attrNames inputsSet == [ "hostPlatform" ] && system != null
+                then
+                  # As only hostPlatform matters in this invocation, we can save
+                  # memory by sharing the Nixpkgs invocation.
+                  # `pkgs` is never evaluated.
+                  self.legacyPackages.${system}
+                else
+                  # We let the module invoke Nixpkgs as usual.
+                  pkgs;
+            };
+          };
         };
       };
     };
