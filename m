From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] stdenv: start working on adding more bootstrap tools
Date: Wed, 13 Oct 2021 03:38:44 +0000
Message-ID: <141448.patch.5bf36e562887@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/5bf36e562887e2215bfd8a64ff31c2daec6fd541
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix                                        | 2 +-
 lib/systems/doubles.nix                          | 1 +
 lib/systems/examples.nix                         | 4 ++++
 pkgs/stdenv/linux/make-bootstrap-tools-cross.nix | 1 +
 pkgs/stdenv/linux/make-bootstrap-tools.nix       | 2 +-
 5 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/flake.nix b/flake.nix
index 1e20fcd40ebe..a049de51b660 100644
--- a/flake.nix
+++ b/flake.nix
@@ -11,7 +11,7 @@
 
       lib = import ./lib;
 
-      systems = lib.systems.supported.hydra;
+      systems = lib.platforms.all;
 
       forAllSystems = f: lib.genAttrs systems (system: f system);
 
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 8af3377fb5bf..9e4181625fb9 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -29,6 +29,7 @@ let
     "armv7l-linux" "i686-linux" "m68k-linux" "mipsel-linux"
     "powerpc64-linux" "powerpc64le-linux" "riscv32-linux"
     "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux"
+    "sparc64-linux"
 
     # MMIXware
     "mmix-mmixware"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 8dfa22ac787e..01e2a8efc418 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -156,6 +156,10 @@ rec {
     config = "s390x-unknown-linux-gnu";
   };
 
+  sparc64 = {
+    config = "sparc64-unknown-linux-gnu";
+  };
+
   arm-embedded = {
     config = "arm-none-eabi";
     libc = "newlib";
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
index d8ab96952b7f..fb9926eb36b3 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix
@@ -21,4 +21,5 @@ in lib.mapAttrs (n: make) (with lib.systems.examples; {
   powerpc64-musl = ppc64-musl;
   powerpc64le = powernv;
   powerpc64le-musl = musl-power;
+  sparc64 = sparc64;
 })
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 0eee6e692fd3..c2bfea368ab0 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -19,7 +19,7 @@ in with pkgs; rec {
   tarMinimal = gnutar.override { acl = null; };
 
   busyboxMinimal = busybox.override {
-    useMusl = !stdenv.targetPlatform.isRiscV;
+    useMusl = (!stdenv.targetPlatform.isRiscV && !stdenv.targetPlatform.isSparc);
     enableStatic = true;
     enableMinimal = true;
     extraConfig = ''
