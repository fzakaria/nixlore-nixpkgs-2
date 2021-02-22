From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abiword: patch FHS path in configure
Date: Mon, 22 Feb 2021 13:48:03 +0000
Message-ID: <114003.patch.319f048fe29c@nixpkgs.nixlore.dev>
In-Reply-To: <114003@nixpkgs.nixlore.dev>
References: <114003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114003/commits/319f048fe29cb4445a3d3f548915dc77e2a7ac4c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed "./configure: line 1: /usr/bin/file: not found" in build log.
---
 pkgs/applications/office/abiword/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
index 4e83f36ea527..59738bb00e28 100644
--- a/pkgs/applications/office/abiword/default.nix
+++ b/pkgs/applications/office/abiword/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, pkg-config, gtk3, fribidi
 , libpng, popt, libgsf, enchant, wv, librsvg, bzip2, libjpeg, perl
-, boost, libxslt, goffice, wrapGAppsHook, gnome3
+, boost, libxslt, goffice, wrapGAppsHook, gnome3, file
 }:
 
 stdenv.mkDerivation rec {
@@ -25,7 +25,9 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    substituteInPlace configure --replace 'enchant >=' 'enchant-2 >='
+    substituteInPlace configure \
+      --replace 'enchant >=' 'enchant-2 >=' \
+      --replace "/usr/bin/file" "${file}/bin/file"
   '';
 
   nativeBuildInputs = [ pkg-config wrapGAppsHook ];
