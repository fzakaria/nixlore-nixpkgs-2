From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] signal-desktop: add missing wayland lib as runtime dependency
Date: Fri, 06 Jan 2023 18:08:44 +0000
Message-ID: <209351.patch.16aa0c9bbf8d@nixpkgs.nixlore.dev>
In-Reply-To: <209351@nixpkgs.nixlore.dev>
References: <209351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209351/commits/16aa0c9bbf8db7eae7e91d9918e6128a77c4c7fe
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 639401568bbd77055af6e32e817cb880d2f28074)
---
 .../networking/instant-messengers/signal-desktop/generic.nix    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
index a0384895d507..ee1d6b8aed1f 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
@@ -47,6 +47,7 @@
 , libdbusmenu
 , libpulseaudio
 , xdg-utils
+, wayland
 }:
 
 stdenv.mkDerivation rec {
@@ -112,6 +113,7 @@ stdenv.mkDerivation rec {
     libnotify
     libdbusmenu
     xdg-utils
+    wayland
   ];
 
   unpackPhase = "dpkg-deb -x $src .";
