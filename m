From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flake.nix: inject Nixpkgs revision into `lib`
Date: Tue, 11 Jul 2023 00:09:52 +0000
Message-ID: <242732.patch.19a765a0379d@nixpkgs.nixlore.dev>
In-Reply-To: <242732@nixpkgs.nixlore.dev>
References: <242732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242732/commits/19a765a0379d0417993a27d2b1394058527953bb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure that e.g. `nixpkgs.lib.trivial.revision` and
`nixpkgs.legacyPackages.x86_64-linux.lib.trivial.version` give correct
results, allowing external consumers to get accurate information on
the exact Nixpkgs version through the usual API without attempting
to laboriously track the input Nixpkgs came from. We also use
`dirty{,Short}Rev` (added in NixOS/nix#5385) as fallbacks to at
least include some commit information when the Nixpkgs tree has
been modified.

Additionally, ensure that `nixpkgs.lib.nixos` gets a `lib` without
its own attribute in it, matching the non-flake usage.
---
 flake.nix | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/flake.nix b/flake.nix
index fa00bffcdf92..f7113a0efdc9 100644
--- a/flake.nix
+++ b/flake.nix
@@ -9,31 +9,34 @@
         nixpkgs = self;
       };
 
-      lib = import ./lib;
+      lib = (import ./lib).extend (final: prev: {
+        trivial = prev.trivial // {
+          versionSuffix = let
+            lastModified = final.substring 0 8 (toString
+              (self.lastModifiedDate or self.lastModified or "19700101"));
+            shortRev = self.shortRev or self.dirtyShortRev or "dirty";
+          in ".${lastModified}.${shortRev}";
+
+          revisionWithDefault = default: self.rev or self.dirtyRev or default;
+        };
+      });
 
       forAllSystems = lib.genAttrs lib.systems.flakeExposed;
     in
     {
-      lib = lib.extend (final: prev: {
-
-        nixos = import ./nixos/lib { lib = final; };
+      lib = lib // {
+        nixos = import ./nixos/lib { inherit lib; };
 
         nixosSystem = args:
           import ./nixos/lib/eval-config.nix (
-            args // {
-              modules = args.modules ++ [{
-                system.nixos.versionSuffix =
-                  ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
-                system.nixos.revision = final.mkIf (self ? rev) self.rev;
-              }];
-            } // lib.optionalAttrs (! args?system) {
+            { inherit lib; } // args // lib.optionalAttrs (! args?system) {
               # Allow system to be set modularly in nixpkgs.system.
               # We set it to null, to remove the "legacy" entrypoint's
               # non-hermetic default.
               system = null;
             }
           );
-      });
+      };
 
       checks.x86_64-linux.tarball = jobs.tarball;
 
@@ -53,7 +56,10 @@
       # attribute it displays `omitted` instead of evaluating all packages,
       # which keeps `nix flake show` on Nixpkgs reasonably fast, though less
       # information rich.
-      legacyPackages = forAllSystems (system: import ./. { inherit system; });
+      legacyPackages = forAllSystems (system: import ./. {
+        inherit system;
+        overlays = [ (_: _: { inherit lib; }) ];
+      });
 
       nixosModules = {
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
