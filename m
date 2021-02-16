From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] redis-desktop-manager: Fix 'missing plugin "xcb"'
Date: Tue, 16 Feb 2021 11:01:16 +0000
Message-ID: <113293.patch.960dd59612ad@nixpkgs.nixlore.dev>
In-Reply-To: <113293@nixpkgs.nixlore.dev>
References: <113293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113293/commits/960dd59612ada2cfde37e800ddc74e0e419c223e
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current redis-desktop-manager derivation fails to start with the
following error:

  Could not find the Qt platform plugin "xcb" in ""

The error seems to be that stdenv.mkDerivation is used instead of
whatever override is used by qt5.callPackage.
---
 pkgs/applications/misc/redis-desktop-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/redis-desktop-manager/default.nix b/pkgs/applications/misc/redis-desktop-manager/default.nix
index 844fd19e22cc..8f57894eab3d 100644
--- a/pkgs/applications/misc/redis-desktop-manager/default.nix
+++ b/pkgs/applications/misc/redis-desktop-manager/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, fetchFromGitiles, pkg-config, libssh2
+{ mkDerivation, lib, fetchFromGitHub, fetchFromGitiles, pkg-config, libssh2
 , qtbase, qtdeclarative, qtgraphicaleffects, qtimageformats, qtquickcontrols
 , qtsvg, qttools, qtquick1, qtcharts
 , qmake
@@ -13,7 +13,7 @@ let
 
 in
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "redis-desktop-manager";
   version = "0.9.1";
 
