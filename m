From: "virchau13" <virchau13@hexular.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ckb-next: fix audio by adding libpulseaudio
Date: Tue, 26 Oct 2021 14:44:08 +0000
Message-ID: <143023.patch.044fa7a0d6c5@nixpkgs.nixlore.dev>
In-Reply-To: <143023@nixpkgs.nixlore.dev>
References: <143023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143023/commits/044fa7a0d6c5074c133b94aa7b4293818655d97a
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes audio by adding libpulseaudio. Without this change, ckb-next
doesn't support proper audio detection; e.g. the mute light does not
work.
This also adds a flag to turn off libpulseaudio inclusion
(enableLibpulseaudio).
---
 pkgs/tools/misc/ckb-next/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
index 81e51bbbf20f..bf67b4b8f896 100644
--- a/pkgs/tools/misc/ckb-next/default.nix
+++ b/pkgs/tools/misc/ckb-next/default.nix
@@ -1,5 +1,6 @@
-{ lib, mkDerivation, fetchFromGitHub, substituteAll, udev
-, pkg-config, qtbase, cmake, zlib, kmod, libXdmcp, qttools, qtx11extras, libdbusmenu }:
+{ lib, mkDerivation, fetchFromGitHub, substituteAll, udev, stdenv
+, pkg-config, qtbase, cmake, zlib, kmod, libXdmcp, qttools, qtx11extras, libdbusmenu
+, enableLibpulseaudio ? stdenv.isLinux, libpulseaudio ? null }:
 
 mkDerivation rec {
   version = "0.4.4";
@@ -20,7 +21,7 @@ mkDerivation rec {
     qttools
     qtx11extras
     libdbusmenu
-  ];
+  ] ++ lib.optional enableLibpulseaudio libpulseaudio;
 
   nativeBuildInputs = [
     pkg-config
