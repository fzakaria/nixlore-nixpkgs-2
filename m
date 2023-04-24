From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Mon, 24 Apr 2023 03:17:22 +0000
Message-ID: <227057.c1519323897@nixpkgs.nixlore.dev>
In-Reply-To: <227057@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#issuecomment-1519323897
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that we were looking at the wrong place:
```diff
--- a/pkgs/development/tools/boost-build/default.nix
+++ b/pkgs/development/tools/boost-build/default.nix
@@ -14,7 +14,7 @@ let
   defaultVersion = "4.4.1";
 in

-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "boost-build";
   version =
     if useBoost ? version
@@ -39,6 +39,8 @@ stdenv.mkDerivation {
   postPatch = ''
     substituteInPlace src/build-system.jam \
     --replace "default-toolset = darwin" "default-toolset = clang-darwin"
+  '' + lib.optionalString (lib.versionAtLeast version "1.82") ''
+    patchShebangs --build src/engine/build.sh
   '';

   nativeBuildInputs = [
```
