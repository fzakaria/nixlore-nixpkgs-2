From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformioPackages.platformio-core: move out of private let
Date: Wed, 14 Dec 2022 18:21:34 +0000
Message-ID: <206115.patch.9985189f0cf2@nixpkgs.nixlore.dev>
In-Reply-To: <206115@nixpkgs.nixlore.dev>
References: <206115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206115/commits/9985189f0cf2d8a36f2a8d32d0ee2cfcfa039d7d
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also supports overlay overrides via the fixpoint
---
 .../embedded/platformio/chrootenv.nix         | 33 +++++++++----------
 pkgs/development/embedded/platformio/core.nix | 21 ++++++++----
 .../embedded/platformio/default.nix           | 26 ++++-----------
 3 files changed, 36 insertions(+), 44 deletions(-)

diff --git a/pkgs/development/embedded/platformio/chrootenv.nix b/pkgs/development/embedded/platformio/chrootenv.nix
index 75f9adf0d3e6..a727aba0dcdb 100644
--- a/pkgs/development/embedded/platformio/chrootenv.nix
+++ b/pkgs/development/embedded/platformio/chrootenv.nix
@@ -1,22 +1,19 @@
-{ lib, buildFHSUserEnv, version, src }:
+{ lib, buildFHSUserEnv
+, zlib, git, xdg-user-dirs
+, python, setuptools, pip, bottle, platformio-core
+}:
 
 let
-  pio-pkgs = pkgs:
-    let
-      python = pkgs.python3;
-      platformio = python.pkgs.callPackage ./core.nix { inherit version src; };
-    in
-    (with pkgs; [
-      zlib
-      git
-      xdg-user-dirs
-    ]) ++ (with python.pkgs; [
-      python
-      setuptools
-      pip
-      bottle
-      platformio
-    ]);
+  pio-pkgs = _: [
+    zlib
+    git
+    xdg-user-dirs
+    python
+    setuptools
+    pip
+    bottle
+    platformio-core
+  ];
 
 in
 buildFHSUserEnv {
@@ -38,7 +35,7 @@ buildFHSUserEnv {
     mkdir -p $out/lib/udev/rules.d
 
     ln -s $out/bin/platformio $out/bin/pio
-    ln -s ${src}/scripts/99-platformio-udev.rules $out/lib/udev/rules.d/99-platformio-udev.rules
+    ln -s ${platformio-core.src}/scripts/99-platformio-udev.rules $out/lib/udev/rules.d/99-platformio-udev.rules
   '';
 
   runScript = "platformio";
diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index afd60ec2aebc..5f2dae55d0bc 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -1,14 +1,23 @@
-{ stdenv, lib, python3
-, fetchFromGitHub
-, fetchPypi
+{ stdenv, lib, fetchFromGitHub, buildPythonApplication
 , git
+, aiofiles, ajsonrpc, bottle, click, click-completion, colorama
+, lockfile, marshmallow, pyelftools, pyserial, requests
+, semantic-version, starlette, tabulate, uvicorn, wsproto, zeroconf
+, jsondiff, pytestCheckHook
 , spdx-license-list-data
-, version, src
 }:
 
-with python3.pkgs; buildPythonApplication rec {
+buildPythonApplication rec {
   pname = "platformio";
-  inherit version src;
+  version = "6.1.5";
+
+  # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
+  src = fetchFromGitHub {
+    owner = "platformio";
+    repo = "platformio-core";
+    rev = "v${version}";
+    sha256 = "sha256-7Wx3O2zL5Dlbk7rooiHutpN63kAjhuYijgsZru+oaOI=";
+  };
 
   patches = [
     ./fix-searchpath.patch
diff --git a/pkgs/development/embedded/platformio/default.nix b/pkgs/development/embedded/platformio/default.nix
index 241914fa3e1e..536d15863e23 100644
--- a/pkgs/development/embedded/platformio/default.nix
+++ b/pkgs/development/embedded/platformio/default.nix
@@ -1,21 +1,7 @@
-{ newScope, fetchFromGitHub }:
+{ python3Packages, platformioPackages, fetchFromGitHub }:
 
-let
-  callPackage = newScope self;
-
-  version = "6.1.5";
-
-  # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
-  src = fetchFromGitHub {
-    owner = "platformio";
-    repo = "platformio-core";
-    rev = "v${version}";
-    sha256 = "sha256-7Wx3O2zL5Dlbk7rooiHutpN63kAjhuYijgsZru+oaOI=";
-  };
-
-  self = {
-    platformio-chrootenv = callPackage ./chrootenv.nix { inherit version src; };
-  };
-
-in
-self
+{
+  callPackage = python3Packages.newScope platformioPackages;
+  platformio-chrootenv = platformioPackages.callPackage ./chrootenv.nix { };
+  platformio-core = platformioPackages.callPackage ./core.nix { };
+}
