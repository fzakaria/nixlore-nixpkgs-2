From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/54] groonga: Switch to autoreconfHook
Date: Wed, 09 Jun 2021 22:28:26 +0000
Message-ID: <126411.patch.4cabdf3bb8d4@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411/commits/4cabdf3bb8d48020dee1fba085a14102cb3c56d7
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `autoreconfHook` rather than manually running `aclocal`.
Clarify removal of `version` file.
---
 pkgs/servers/search/groonga/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
index 34c46f5b6494..037bf96ab7b9 100644
--- a/pkgs/servers/search/groonga/default.nix
+++ b/pkgs/servers/search/groonga/default.nix
@@ -1,8 +1,7 @@
-{ lib, stdenv, fetchurl, mecab, kytea, libedit, pkg-config
+{ lib, stdenv, fetchurl, autoreconfHook, mecab, kytea, libedit, pkg-config
 , suggestSupport ? false, zeromq, libevent, msgpack
 , lz4Support  ? false, lz4
 , zlibSupport ? false, zlib
-, autoconf, automake
 }:
 
 stdenv.mkDerivation rec {
@@ -16,8 +15,8 @@ stdenv.mkDerivation rec {
   };
 
   preConfigure = ''
+    # To avoid problems due to libc++abi 11 using `#include <version>`.
     rm version
-    aclocal
   '';
 
   buildInputs = with lib;
@@ -26,7 +25,7 @@ stdenv.mkDerivation rec {
     ++ optional zlibSupport zlib
     ++ optionals suggestSupport [ zeromq libevent msgpack ];
 
-  nativeBuildInputs = [ autoconf automake pkg-config ];
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   configureFlags = with lib;
        optional zlibSupport "--with-zlib"
