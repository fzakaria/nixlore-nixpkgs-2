From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage-crypto: allow compiling with ocaml-freestanding
Date: Tue, 30 Mar 2021 13:21:42 +0000
Message-ID: <118062.patch.318d98aa0ded@nixpkgs.nixlore.dev>
In-Reply-To: <118062@nixpkgs.nixlore.dev>
References: <118062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118062/commits/318d98aa0deddb175d9c49c4bf8b3e2756e489e0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-crypto/default.nix       | 15 +++++++++++++--
 .../mirage-crypto/makefile-no-opam.patch          | 11 +++++++++++
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/mirage-crypto/makefile-no-opam.patch

diff --git a/pkgs/development/ocaml-modules/mirage-crypto/default.nix b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
index ab48e01950e6..e3623818ea75 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/default.nix
@@ -1,4 +1,7 @@
-{ lib, fetchurl, buildDunePackage, ounit, cstruct, dune-configurator, eqaf, pkg-config }:
+{ lib, fetchurl, buildDunePackage, ounit, cstruct, dune-configurator, eqaf, pkg-config
+, withFreestanding ? false
+, ocaml-freestanding
+}:
 
 buildDunePackage rec {
   minimumOCamlVersion = "4.08";
@@ -11,13 +14,21 @@ buildDunePackage rec {
     sha256 = "8a5976fe7837491d2fbd1917b77524776f70ae590e9f55cf757cc8951b5481fc";
   };
 
+  patches = [
+    ./makefile-no-opam.patch
+  ];
+
   useDune2 = true;
 
   doCheck = true;
   checkInputs = [ ounit ];
 
   nativeBuildInputs = [ dune-configurator pkg-config ];
-  propagatedBuildInputs = [ cstruct eqaf ];
+  propagatedBuildInputs = [
+    cstruct eqaf
+  ] ++ lib.optionals withFreestanding [
+    ocaml-freestanding
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/mirage/mirage-crypto";
diff --git a/pkgs/development/ocaml-modules/mirage-crypto/makefile-no-opam.patch b/pkgs/development/ocaml-modules/mirage-crypto/makefile-no-opam.patch
new file mode 100644
index 000000000000..cf49737316b5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-crypto/makefile-no-opam.patch
@@ -0,0 +1,11 @@
+diff --git a/freestanding/Makefile b/freestanding/Makefile
+index 74fcb59..f732082 100644
+--- a/freestanding/Makefile
++++ b/freestanding/Makefile
+@@ -1,4 +1,6 @@
++ifneq (, $(shell command -v opam))
+ PKG_CONFIG_PATH := $(shell opam config var prefix)/lib/pkgconfig
++endif
+ 
+ EXISTS := $(shell PKG_CONFIG_PATH=$(PKG_CONFIG_PATH) pkg-config --exists ocaml-freestanding; echo $$?)
+ 
