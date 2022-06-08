From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: 6.0.1 -> 6.0.2
Date: Wed, 08 Jun 2022 19:07:52 +0000
Message-ID: <176941.patch.6f93f465f732@nixpkgs.nixlore.dev>
In-Reply-To: <176941@nixpkgs.nixlore.dev>
References: <176941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176941/commits/6f93f465f73204d36043393321eaf578c4eb88b4
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/platformio/platformio-core/releases/tag/v6.0.2

Next to the version bump, I refactored the redundant meta block and
added myself as a maintainer, as I created the last package bumps.
---
 .../embedded/platformio/chrootenv.nix         | 12 ++------
 pkgs/development/embedded/platformio/core.nix | 28 +++++++++++--------
 .../embedded/platformio/default.nix           | 16 ++++++++---
 .../platformio/missing-udev-rules-nixos.patch |  2 +-
 4 files changed, 32 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/embedded/platformio/chrootenv.nix b/pkgs/development/embedded/platformio/chrootenv.nix
index fbabfe982de0..8f5d83f2e2b2 100644
--- a/pkgs/development/embedded/platformio/chrootenv.nix
+++ b/pkgs/development/embedded/platformio/chrootenv.nix
@@ -1,11 +1,11 @@
-{ lib, buildFHSUserEnv, version, src }:
+{ lib, buildFHSUserEnv, version, src, meta }:
 
 let
   pio-pkgs = pkgs:
     let
       python = pkgs.python3.override {
         packageOverrides = self: super: {
-          platformio = self.callPackage ./core.nix { inherit version src; };
+          platformio = self.callPackage ./core.nix { inherit version src meta; };
         };
       };
     in
@@ -29,13 +29,7 @@ buildFHSUserEnv {
   # disabled temporarily because fastdiff no longer support 32bit
   # multiPkgs = pio-pkgs;
 
-  meta = with lib; {
-    description = "An open source ecosystem for IoT development";
-    homepage = "https://platformio.org";
-    maintainers = with maintainers; [ mog ];
-    license = licenses.asl20;
-    platforms = with platforms; linux;
-  };
+  inherit meta;
 
   extraInstallCommands = ''
     mkdir -p $out/lib/udev/rules.d
diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index f44ba4e95b8e..5f3b721f75f1 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -3,12 +3,21 @@
 , fetchPypi
 , git
 , spdx-license-list-data
-, version, src
+, version, src, meta
 }:
 
 let
   python = python3.override {
     packageOverrides = self: super: {
+      semantic-version = super.semantic-version.overridePythonAttrs (oldAttrs: rec {
+        version = "2.10.0";
+        src = fetchPypi {
+          pname = "semantic_version";
+          inherit version;
+          sha256 = "sha256-vau20zaZjLs3jUuds6S1ah4yNXAdwF6iaQ2amX7VBBw=";
+        };
+      });
+
       starlette = super.starlette.overridePythonAttrs (oldAttrs: rec {
         version = "0.20.0";
         src = fetchFromGitHub {
@@ -96,6 +105,10 @@ with python.pkgs; buildPythonApplication rec {
     "commands/test_lib_complex.py::test_lib_show"
     "commands/test_lib_complex.py::test_lib_stats"
     "commands/test_lib_complex.py::test_search"
+    "misc/test_maintenance.py::test_check_pio_upgrade"
+    "misc/test_misc.py::test_api_cache"
+    "misc/test_misc.py::test_ping_internet_ips"
+    "misc/test_misc.py::test_platformio_cli"
     "package/test_manager.py::test_download"
     "package/test_manager.py::test_install_force"
     "package/test_manager.py::test_install_from_registry"
@@ -108,9 +121,6 @@ with python.pkgs; buildPythonApplication rec {
     "test_builder.py::test_build_unflags"
     "test_builder.py::test_debug_custom_build_flags"
     "test_builder.py::test_debug_default_build_flags"
-    "test_misc.py::test_api_cache"
-    "test_misc.py::test_ping_internet_ips"
-    "test_misc.py::test_platformio_cli"
     "test_pkgmanifest.py::test_packages"
   ]) ++ (map (e: "--ignore=tests/${e}") [
     "commands/pkg/test_install.py"
@@ -126,7 +136,7 @@ with python.pkgs; buildPythonApplication rec {
     "commands/test_run.py"
     "commands/test_test.py"
     "commands/test_update.py"
-    "test_ino2cpp.py"
+    "misc/ino2cpp/test_ino2cpp.py"
     "test_maintenance.py"
   ]) ++ [
     "tests"
@@ -147,11 +157,5 @@ with python.pkgs; buildPythonApplication rec {
       --replace "zeroconf==0.38.*" "zeroconf"
   '';
 
-  meta = with lib; {
-    broken = stdenv.isAarch64;
-    description = "An open source ecosystem for IoT development";
-    homepage = "https://platformio.org";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mog makefu ];
-  };
+  inherit meta;
 }
diff --git a/pkgs/development/embedded/platformio/default.nix b/pkgs/development/embedded/platformio/default.nix
index 000c23898ff4..55d41f8d59e1 100644
--- a/pkgs/development/embedded/platformio/default.nix
+++ b/pkgs/development/embedded/platformio/default.nix
@@ -1,21 +1,29 @@
 
-{ newScope, fetchFromGitHub }:
+{ stdenv, lib, newScope, fetchFromGitHub }:
 
 let
   callPackage = newScope self;
 
-  version = "6.0.1";
+  version = "6.0.2";
 
   # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
   src = fetchFromGitHub {
     owner = "platformio";
     repo = "platformio-core";
     rev = "v${version}";
-    sha256 = "sha256-noLdQctAaMNmfuxI3iybHFx3Q9aTr3gZaUZ+/uO+fnA=";
+    sha256 = "sha256-yfUF9+M45ZSjmB275kTs8+/Q8Q5FMmr63e3Om8dPi2k=";
+  };
+
+  meta = with lib; {
+    broken = stdenv.isAarch64;
+    description = "An open source ecosystem for IoT development";
+    homepage = "https://platformio.org";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mog makefu oxzi ];
   };
 
   self = {
-    platformio-chrootenv = callPackage ./chrootenv.nix { inherit version src; };
+    platformio-chrootenv = callPackage ./chrootenv.nix { inherit version src meta; };
   };
 
 in self
diff --git a/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch b/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch
index 36af82245c53..2a978496a19b 100644
--- a/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch
+++ b/pkgs/development/embedded/platformio/missing-udev-rules-nixos.patch
@@ -5,7 +5,7 @@ index ef1d3bab..445174fc 100644
 @@ -57,6 +57,7 @@ class MissedUdevRules(InvalidUdevRules):
      MESSAGE = (
          "Warning! Please install `99-platformio-udev.rules`. \nMore details: "
-         "https://docs.platformio.org/page/faq.html#platformio-udev-rules"
+         "https://docs.platformio.org/en/latest/core/installation/udev-rules.html"
 +        "On NixOS add the platformio package to services.udev.packages"
      )
  
