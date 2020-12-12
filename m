From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qbittorrent: clean-up
Date: Sat, 12 Dec 2020 11:26:18 +0000
Message-ID: <106735.patch.79d4fb0862b1@nixpkgs.nixlore.dev>
In-Reply-To: <106735@nixpkgs.nixlore.dev>
References: <106735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106735/commits/79d4fb0862b1cea1c7e4466dd1d036845c1df06b
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/qbittorrent/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
index 1550bfeb94d9..5efd6910043f 100644
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ b/pkgs/applications/networking/p2p/qbittorrent/default.nix
@@ -1,13 +1,13 @@
 { mkDerivation, lib, fetchFromGitHub, pkgconfig
 , boost, libtorrentRasterbar, qtbase, qttools, qtsvg
-, debugSupport ? false # Debugging
-, guiSupport ? true, dbus ? null # GUI (disable to run headless)
+, debugSupport ? false
+, guiSupport ? true, dbus ? null # GUI OR headless
 , webuiSupport ? true # WebUI
 }:
 
 assert guiSupport -> (dbus != null);
-with lib;
 
+with lib;
 mkDerivation rec {
   pname = "qbittorrent";
   version = "4.3.1";
@@ -19,7 +19,6 @@ mkDerivation rec {
     sha256 = "17ih00q7idrpl3b2vgh4smva6lazs5jw06pblriscn1lrwdvrc38";
   };
 
-  # NOTE: 2018-05-31: CMake is working but it is not officially supported
   nativeBuildInputs = [ pkgconfig ];
 
   buildInputs = [ boost libtorrentRasterbar qtbase qttools qtsvg ]
