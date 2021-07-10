From: "diffumist" <git@diffumist.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: use lib.optionals
Date: Sat, 10 Jul 2021 13:02:45 +0000
Message-ID: <129849.patch.d14e5bc4065c@nixpkgs.nixlore.dev>
In-Reply-To: <129849@nixpkgs.nixlore.dev>
References: <129849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129849/commits/d14e5bc4065c09d93e25276350df82e83feb4002
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/common.nix  | 4 ++--
 pkgs/applications/editors/jetbrains/default.nix | 3 +--
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
index aa1abdc43803..5dbedc65fef2 100644
--- a/pkgs/applications/editors/jetbrains/common.nix
+++ b/pkgs/applications/editors/jetbrains/common.nix
@@ -40,8 +40,8 @@ with stdenv; lib.makeOverridable mkDerivation rec {
     makeWrapper
     patchelf
     unzip
-  ] ++ optional (!stdenv.isDarwin) [ autoPatchelfHook ];
-  buildInputs = lib.optional (!stdenv.isDarwin) [
+  ] ++ optionals (!stdenv.isDarwin) [ autoPatchelfHook ];
+  buildInputs = lib.optionals (!stdenv.isDarwin) [
     libdbusmenu
     python3
     stdenv.cc.cc
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 6105a8388391..aa9746e4a7ff 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -1,8 +1,7 @@
 { lib, stdenv, callPackage, fetchurl
-, jdk, cmake, zlib
+, jdk, cmake, zlib, python3
 , dotnet-sdk_5
 , vmopts ? null
-, python3
 }:
 
 with lib;
