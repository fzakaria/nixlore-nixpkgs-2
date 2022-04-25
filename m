From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] libpipeline: 1.5.4 -> 1.5.6
Date: Mon, 25 Apr 2022 07:27:15 +0000
Message-ID: <170215.patch.52cf8fea4fef@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215/commits/52cf8fea4fefeb990d72d2159ce42cf7cf94dd2f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit bumps libpipeline and drops the gnulib patch since the
vendored copy of gnulib has been updated.  I avoided squashing this
commit into the previous one since knowing how to patch libpipeline
1.5.4 without upgrading might be useful (for example, in a git bisect
or cherry-pick).
---
 .../libraries/libpipeline/default.nix          | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/libpipeline/default.nix b/pkgs/development/libraries/libpipeline/default.nix
index 7cab0816147e..3630980353a5 100644
--- a/pkgs/development/libraries/libpipeline/default.nix
+++ b/pkgs/development/libraries/libpipeline/default.nix
@@ -1,7 +1,4 @@
-{ lib, stdenv, fetchurl
-, gnulib
-, runCommand
-, patchutils }:
+{ lib, stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
   pname = "libpipeline";
@@ -12,18 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-uLRRlJiQIqeewTF/ZKKnWxVRsqVb6gb2dwTLKi5GkLA=";
   };
 
-  patches = lib.optionals stdenv.isDarwin [
-    ./fix-on-osx.patch
-  ] ++ [
-    (runCommand "longdouble-redirect-patch-extraPrefix" {} ''
-      ${patchutils}/bin/filterdiff \
-        --strip=1 \
-        --addoldprefix=a/gl/ \
-        --addnewprefix=b/gl/ \
-        ${gnulib.passthru.longdouble-redirect-patch} \
-        > $out
-    '')
-  ];
+  patches = lib.optionals stdenv.isDarwin [ ./fix-on-osx.patch ];
 
   meta = with lib; {
     homepage = "http://libpipeline.nongnu.org";
