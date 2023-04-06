From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mujs: 1.3.2 -> 1.3.3
Date: Thu, 06 Apr 2023 07:45:25 +0000
Message-ID: <224963.patch.5684639237ba@nixpkgs.nixlore.dev>
In-Reply-To: <224963@nixpkgs.nixlore.dev>
References: <224963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224963/commits/5684639237ba87c357c56553efbdedda7aa303a0
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it added an updater script.
---
 .../development/interpreters/mujs/default.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/mujs/default.nix b/pkgs/development/interpreters/mujs/default.nix
index 1c0db241c1c8..319e039f5c59 100644
--- a/pkgs/development/interpreters/mujs/default.nix
+++ b/pkgs/development/interpreters/mujs/default.nix
@@ -1,12 +1,18 @@
-{ lib, stdenv, fetchurl, fetchpatch, readline }:
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, readline
+, gitUpdater
+}:
 
 stdenv.mkDerivation rec {
   pname = "mujs";
-  version = "1.3.2";
+  version = "1.3.3";
 
   src = fetchurl {
-    url = "https://mujs.com/downloads/mujs-${version}.tar.xz";
-    sha256 = "sha256-SIZZP8aIsM3M0x5ey+Wv560b7iOqaeZnuHGv1d/GQMM=";
+    url = "https://mujs.com/downloads/mujs-${version}.tar.gz";
+    hash = "sha256-4sXuVBbf2iIwx6DLeJXfmpstWyBluxjn5k3sKnlqvhs=";
   };
 
   patches = lib.optionals stdenv.isDarwin [
@@ -23,6 +29,11 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "prefix=$(out)" ];
 
+  passthru.updateScript = gitUpdater {
+    # No nicer place to track releases
+    url = "git://git.ghostscript.com/mujs.git";
+  };
+
   meta = with lib; {
     homepage = "https://mujs.com/";
     description = "A lightweight, embeddable Javascript interpreter";
