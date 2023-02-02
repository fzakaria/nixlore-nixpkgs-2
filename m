From: "EvanPiro" <dev.evanpiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add flake formatter
Date: Thu, 02 Feb 2023 16:12:11 +0000
Message-ID: <214206.patch.295504c93273@nixpkgs.nixlore.dev>
In-Reply-To: <214206@nixpkgs.nixlore.dev>
References: <214206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214206/commits/295504c93273e1cf4387a09d6ea5622eb5a49fcd
X-GitHub-Login: EvanPiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/flake.nix b/flake.nix
index f9442d8ea2d2..1b9147a2e88c 100644
--- a/flake.nix
+++ b/flake.nix
@@ -12,8 +12,19 @@
       lib = import ./lib;
 
       forAllSystems = lib.genAttrs lib.systems.flakeExposed;
+      # The "legacy" in `legacyPackages` doesn't imply that the packages exposed
+      # through this attribute are "legacy" packages. Instead, `legacyPackages`
+      # is used here as a substitute attribute name for `packages`. The problem
+      # with `packages` is that it makes operations like `nix flake show
+      # nixpkgs` unusably slow due to the sheer number of packages the Nix CLI
+      # needs to evaluate. But when the Nix CLI sees a `legacyPackages`
+      # attribute it displays `omitted` instead of evaluating all packages,
+      # which keeps `nix flake show` on Nixpkgs reasonably fast, though less
+      # information rich.
+      legacyPackages = forAllSystems (system: import ./. { inherit system; });
     in
     {
+      inherit legacyPackages;
       lib = lib.extend (final: prev: {
 
         nixos = import ./nixos/lib { lib = final; };
@@ -36,6 +47,7 @@
       });
 
       checks.x86_64-linux.tarball = jobs.tarball;
+      formatter.x86_64-linux = legacyPackages.x86_64-linux.nixpkgs-fmt;
 
       htmlDocs = {
         nixpkgsManual = jobs.manual;
@@ -44,17 +56,6 @@
         }).nixos.manual.x86_64-linux;
       };
 
-      # The "legacy" in `legacyPackages` doesn't imply that the packages exposed
-      # through this attribute are "legacy" packages. Instead, `legacyPackages`
-      # is used here as a substitute attribute name for `packages`. The problem
-      # with `packages` is that it makes operations like `nix flake show
-      # nixpkgs` unusably slow due to the sheer number of packages the Nix CLI
-      # needs to evaluate. But when the Nix CLI sees a `legacyPackages`
-      # attribute it displays `omitted` instead of evaluating all packages,
-      # which keeps `nix flake show` on Nixpkgs reasonably fast, though less
-      # information rich.
-      legacyPackages = forAllSystems (system: import ./. { inherit system; });
-
       nixosModules = {
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
       };
