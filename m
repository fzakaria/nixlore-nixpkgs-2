From: "Yves Fischer" <yvesf+git@xapek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] unpaper: fix cross compilation
Date: Sat, 20 Aug 2022 20:49:59 +0000
Message-ID: <187639.patch.282e5b48bd0d@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639/commits/282e5b48bd0dff98ba893db2bfcc9e09729fd9bb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

depend on xsltproc from build system architecture
---
 pkgs/tools/graphics/unpaper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/unpaper/default.nix b/pkgs/tools/graphics/unpaper/default.nix
index fdd8cb80e567..9b8542a86bba 100644
--- a/pkgs/tools/graphics/unpaper/default.nix
+++ b/pkgs/tools/graphics/unpaper/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, ffmpeg_4, libxslt }:
+{ lib, stdenv, fetchurl, buildPackages, pkg-config, ffmpeg_4 }:
 
 stdenv.mkDerivation rec {
   pname = "unpaper";
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "0c5rbkxbmy9k8vxjh4cv0bgnqd3wqc99yzw215vkyjslvbsq8z13";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ffmpeg_4 libxslt ];
+  nativeBuildInputs = [ pkg-config buildPackages.libxslt.bin ];
+  buildInputs = [ ffmpeg_4 ];
 
   meta = with lib; {
     homepage = "https://www.flameeyes.eu/projects/unpaper";
