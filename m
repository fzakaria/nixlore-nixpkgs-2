From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] check: switch to cmake for build
Date: Mon, 11 Sep 2023 23:41:32 +0000
Message-ID: <254641.patch.b182741d2766@nixpkgs.nixlore.dev>
In-Reply-To: <254641@nixpkgs.nixlore.dev>
References: <254641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254641/commits/b182741d27668ea3fd196cb1b60bf84f788ce1d1
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autotools seems to have issues around vsnprintf when compiling with fortification on powerpc64-musl. this problem doesn't appear on other platforms, or when using cmake.
---
 pkgs/development/libraries/check/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/check/default.nix b/pkgs/development/libraries/check/default.nix
index 8add9c623470..cde01a15054f 100644
--- a/pkgs/development/libraries/check/default.nix
+++ b/pkgs/development/libraries/check/default.nix
@@ -1,4 +1,5 @@
 { fetchurl, lib, stdenv
+, cmake
 , CoreServices
 }:
 
@@ -14,6 +15,10 @@ stdenv.mkDerivation rec {
   # Test can randomly fail: https://hydra.nixos.org/build/7243912
   doCheck = false;
 
+  # this project supports both autotools and cmake, but using autotools causes issues with snprintf
+  # functions when compiling for powerpc64-musl with fortify enabled
+  nativeBuildInputs = [ cmake ];
+
   buildInputs = lib.optional stdenv.isDarwin CoreServices;
 
   meta = with lib; {
