From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/99] revert 34c8d45f02c for upstream fix
Date: Mon, 09 May 2022 08:38:03 +0000
Message-ID: <172150.patch.8973b0a08acf@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150/commits/8973b0a08acf6005596ee597a4ef3a99d3a88fad
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 34c8d45f02cb5666670089226364b73dc7462007.
---
 pkgs/development/libraries/libiio/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
index da310bcb2c10..e704076ab57a 100644
--- a/pkgs/development/libraries/libiio/default.nix
+++ b/pkgs/development/libraries/libiio/default.nix
@@ -50,11 +50,6 @@ stdenv.mkDerivation rec {
 
     substituteInPlace libiio.rules.cmakein \
       --replace /bin/sh ${runtimeShell}
-
-    # https://github.com/analogdevicesinc/libiio/issues/848
-    substituteInPlace libiio.pc.cmakein \
-      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
-      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
   '';
 
   postInstall = ''
