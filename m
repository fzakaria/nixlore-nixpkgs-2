From: "Andrea Bueide" <andrea@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Clean a few things up
Date: Fri, 12 Aug 2022 10:51:12 +0000
Message-ID: <186263.patch.738580fee536@nixpkgs.nixlore.dev>
In-Reply-To: <186263@nixpkgs.nixlore.dev>
References: <186263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186263/commits/738580fee5367f9675629e259f9492623b45c17c
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 2 +-
 pkgs/applications/editors/jetbrains/shell.nix   | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 8ee127c0b004..8ee8aff4d818 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, callPackage, fetchurl
-, jdk, cmake, gdb, zlib, python3, gdbm
+, jdk, cmake, gdb, zlib, python3
 , dotnet-sdk_6
 , maven
 , autoPatchelfHook
diff --git a/pkgs/applications/editors/jetbrains/shell.nix b/pkgs/applications/editors/jetbrains/shell.nix
index 716965a96ffb..bf2ec7ceea04 100644
--- a/pkgs/applications/editors/jetbrains/shell.nix
+++ b/pkgs/applications/editors/jetbrains/shell.nix
@@ -1,7 +1,7 @@
 { pkgs ? import <nixpkgs> {} }:
 let
   python = pkgs.python3;
-  python-with-my-packages = python.withPackages (p: with p; [
+  packages = python.withPackages (p: with p; [
     xmltodict
     requests
     packaging
@@ -9,9 +9,9 @@ let
 in
 pkgs.mkShell {
   buildInputs = [
-    python-with-my-packages
+    packages
   ];
   shellHook = ''
-    PYTHONPATH=${python-with-my-packages}/${python-with-my-packages.sitePackages}
+    PYTHONPATH=${packages}/${packages.sitePackages}
   '';
 }
