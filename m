From: "Shane Sveller" <shanesveller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua-language-server: Include ditto on MacOS builds
Date: Sun, 23 Jul 2023 13:19:05 +0000
Message-ID: <245032.patch.d4fa41ba372a@nixpkgs.nixlore.dev>
In-Reply-To: <245032@nixpkgs.nixlore.dev>
References: <245032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245032/commits/d4fa41ba372ae69df2b6afb5ff7776c7bd738ee4
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump for this package occurred in #244668, and upstream project updated its Luamake content during that release, which included this commit:
https://github.com/actboy168/luamake/commit/0520ace94e7e62bea62403e666293fc36b84fa94

https://github.com/LuaLS/lua-language-server/compare/3.6.23...3.6.24
https://github.com/LuaLS/lua-language-server/commit/04ab77081defa1d66598a4429ad5707f5ab6a06d
https://github.com/actboy168/luamake/compare/22f861ac8444d1b85ceb29561b2a599fcbff4e3f...295950da763e2bf75956c56fdc7c8c2877aac4ad
---
 .../tools/language-servers/lua-language-server/default.nix     | 3 ++-
 pkgs/top-level/all-packages.nix                                | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/lua-language-server/default.nix b/pkgs/development/tools/language-servers/lua-language-server/default.nix
index ca378f0a8b42..17dd2019c813 100644
--- a/pkgs/development/tools/language-servers/lua-language-server/default.nix
+++ b/pkgs/development/tools/language-servers/lua-language-server/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, ninja, makeWrapper, CoreFoundation, Foundation }:
+{ lib, stdenv, fetchFromGitHub, ninja, makeWrapper, CoreFoundation, Foundation, ditto }:
 
 stdenv.mkDerivation rec {
   pname = "lua-language-server";
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals stdenv.isDarwin [
     CoreFoundation
     Foundation
+    ditto
   ];
 
   postPatch = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7b067f71fe7..e9af3061d4c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18175,6 +18175,7 @@ with pkgs;
 
   lua-language-server = darwin.apple_sdk_11_0.callPackage ../development/tools/language-servers/lua-language-server {
     inherit (darwin.apple_sdk_11_0.frameworks) CoreFoundation Foundation;
+    inherit (darwin) ditto;
   };
 
   metals = callPackage ../development/tools/language-servers/metals { };
