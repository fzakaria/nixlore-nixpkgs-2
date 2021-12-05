From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linux: add withPAM boolean flag
Date: Sun, 05 Dec 2021 14:41:03 +0000
Message-ID: <148717.patch.9d10b8a3d531@nixpkgs.nixlore.dev>
In-Reply-To: <148717@nixpkgs.nixlore.dev>
References: <148717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148717/commits/9d10b8a3d531238163c4d4c75091061ee7781dc0
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it explicit that pam dependency is optional.
---
 pkgs/os-specific/linux/util-linux/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index b3536e038f0b..d875423f4346 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -1,10 +1,11 @@
 { lib, stdenv, fetchurl, pkg-config, zlib, shadow, libcap_ng
-, ncurses ? null, pam, systemd ? null
+, ncurses ? null, pam, withPAM ? true, systemd ? null
 , nlsSupport ? true
 , audit ? null
 }:
 
-assert stdenv.hostPlatform.isStatic -> audit != null;
+assert withPAM -> pam != null;
+assert (withPAM && stdenv.hostPlatform.isStatic) -> audit != null;
 
 stdenv.mkDerivation rec {
   pname = "util-linux";
@@ -59,7 +60,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs =
-    [ zlib pam libcap_ng ]
+    [ zlib libcap_ng ]
+    ++ lib.optional withPAM pam
     ++ lib.filter (p: p != null) [ ncurses systemd ]
     # not sure how util-linux is linking with linux-pam,
     # probably just with a simplistic -lpam.
