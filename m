From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages: Improve unsupported throws
Date: Fri, 10 Feb 2023 20:22:30 +0000
Message-ID: <215721.patch.bb81b70e01a4@nixpkgs.nixlore.dev>
In-Reply-To: <215721@nixpkgs.nixlore.dev>
References: <215721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215721/commits/bb81b70e01a498ca88735f7ac5c9cfdb6671386b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by consistently printing the system and package name.
---
 pkgs/development/python-modules/debugpy/default.nix  |  2 +-
 .../home-assistant-chip-core/default.nix             |  2 +-
 .../python-modules/playwright/default.nix            |  6 ++++--
 pkgs/development/python-modules/torch/bin.nix        | 12 +++++-------
 pkgs/development/python-modules/torchaudio/bin.nix   |  7 ++++---
 pkgs/development/python-modules/torchvision/bin.nix  |  7 +++----
 6 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
index c45d6621398f..57b1c04a3727 100644
--- a/pkgs/development/python-modules/debugpy/default.nix
+++ b/pkgs/development/python-modules/debugpy/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage rec {
       "x86_64-darwin"  = "-std=c++11 -lc -D_REENTRANT -dynamiclib -o attach_x86_64.dylib";
       "i686-darwin"    = "-std=c++11 -lc -D_REENTRANT -dynamiclib -o attach_x86.dylib";
       "aarch64-darwin" = "-std=c++11 -lc -D_REENTRANT -dynamiclib -o attach_arm64.dylib";
-    }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")}
+    }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system} for package ${pname}")}
   )'';
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/home-assistant-chip-core/default.nix b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
index c5c199f50539..715a78a1e5e5 100644
--- a/pkgs/development/python-modules/home-assistant-chip-core/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
         name = "x86_64";
         hash = "sha256-zXxbDGfyFUXuEnaH4a8R4LXH0gfbMCkKPBJJGp77xHM=";
       };
-    }.${stdenv.system} or (throw "Unsupported system");
+    }.${stdenv.system} or (throw "Unsupported system ${stdenv.system} for package ${pname}");
   in fetchPypi {
     pname = "home_assistant_chip_core";
     inherit version format;
diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index e57655c2227c..f4bbe8820724 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -21,8 +21,10 @@
 }:
 
 let
+  pname = "playwright";
+
   inherit (stdenv.hostPlatform) system;
-  throwSystem = throw "Unsupported system: ${system}";
+  throwSystem = throw "Unsupported system ${system} for package ${pname}";
 
   driverVersion = "1.27.1";
 
@@ -135,7 +137,7 @@ let
   '');
 in
 buildPythonPackage rec {
-  pname = "playwright";
+  inherit pname;
   version = "1.27.1";
   format = "setuptools";
   disabled = pythonOlder "3.7";
diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
index e9018c123d46..ccd0822d9d82 100644
--- a/pkgs/development/python-modules/torch/bin.nix
+++ b/pkgs/development/python-modules/torch/bin.nix
@@ -17,16 +17,14 @@
 }:
 
 let
+  pname = "torch";
+  version = "1.13.1"; # Don't forget to update torch to the same version.
+
   pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
   srcs = import ./binary-hashes.nix version;
-  unsupported = throw "Unsupported system";
-  version = "1.13.1";
+  unsupported = throw "Unsupported system ${stdenv.system} for package ${pname}-bin";
 in buildPythonPackage {
-  inherit version;
-
-  pname = "torch";
-  # Don't forget to update torch to the same version.
-
+  inherit pname version;
   format = "wheel";
 
   disabled = !(isPy37 || isPy38 || isPy39 || isPy310);
diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
index f3656aa0a46f..c6f364e59dab 100644
--- a/pkgs/development/python-modules/torchaudio/bin.nix
+++ b/pkgs/development/python-modules/torchaudio/bin.nix
@@ -18,9 +18,10 @@ buildPythonPackage rec {
   format = "wheel";
 
   src =
-    let pyVerNoDot = lib.replaceStrings [ "." ] [ "" ] python.pythonVersion;
-        unsupported = throw "Unsupported system";
-        srcs = (import ./binary-hashes.nix version)."${stdenv.system}-${pyVerNoDot}" or unsupported;
+    let
+     pyVerNoDot = lib.replaceStrings [ "." ] [ "" ] python.pythonVersion;
+     unsupported = throw "Unsupported system ${stdenv.system} for package ${pname}-bin";
+     srcs = (import ./binary-hashes.nix version)."${stdenv.system}-${pyVerNoDot}" or unsupported;
     in fetchurl srcs;
 
   disabled = !(isPy37 || isPy38 || isPy39 || isPy310);
diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
index afa862ab4778..db33464807c9 100644
--- a/pkgs/development/python-modules/torchvision/bin.nix
+++ b/pkgs/development/python-modules/torchvision/bin.nix
@@ -13,14 +13,13 @@
 }:
 
 let
+  pname = "torchvision";
   pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
   srcs = import ./binary-hashes.nix version;
-  unsupported = throw "Unsupported system";
+  unsupported = throw "Unsupported system ${stdenv.system} for package ${pname}-bin";
   version = "0.14.1";
 in buildPythonPackage {
-  inherit version;
-
-  pname = "torchvision";
+  inherit pname version;
 
   format = "wheel";
 
