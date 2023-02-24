From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] show that it works
Date: Fri, 24 Feb 2023 04:51:58 +0000
Message-ID: <217962.patch.b4137846afe5@nixpkgs.nixlore.dev>
In-Reply-To: <217962@nixpkgs.nixlore.dev>
References: <217962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217962/commits/b4137846afe51eb478353923f44c638fef8d16b3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keepassxc> cc1: warning: command-line option '-Wno-old-style-cast' is valid for C++/ObjC++ but not for C

declare -x NIX_CFLAGS_COMPILE="..."
---
 pkgs/applications/misc/keepassxc/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/keepassxc/default.nix b/pkgs/applications/misc/keepassxc/default.nix
index 1870c21bed13..998b4836e975 100644
--- a/pkgs/applications/misc/keepassxc/default.nix
+++ b/pkgs/applications/misc/keepassxc/default.nix
@@ -49,12 +49,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-amedKK9nplLVJTldeabN3/c+g/QesrdH+qx+rba2/4s=";
   };
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang [
+  __structuredAttrs = true;
+  env.NIX_CFLAGS_COMPILE = lib.optionals true [
     "-Wno-old-style-cast"
     "-Wno-error"
     "-D__BIG_ENDIAN__=${if stdenv.isBigEndian then "1" else "0"}"
   ];
 
+  postConfigure = ''
+    typeset -p NIX_CFLAGS_COMPILE
+  '';
+
   NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-rpath ${libargon2}/lib";
 
   patches = [
