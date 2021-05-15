From: "Rob Whitaker" <dev@robwhitaker.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Remove null defaults from Godot package params and add withUdev flag
Date: Sat, 15 May 2021 15:52:51 +0000
Message-ID: <123126.patch.10f6c8ba2a06@nixpkgs.nixlore.dev>
In-Reply-To: <123126@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126/commits/10f6c8ba2a06c2653454ffbf133df9c443f2da4a
X-GitHub-Login: robwhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Since these packages are coming from a `callPackage` call, they should
  always exist, making the `null` defaults redundant.
* Using `withUdev` instead of a null check makes it easier to discover
  the option and clearer what it is doing (building with udev support).
---
 pkgs/development/tools/godot/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 0b4ae87ccb5e..94985772f951 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -1,13 +1,15 @@
-{ stdenv, lib, fetchFromGitHub, scons, pkg-config, libudev ? null, libX11
-, libXcursor , libXinerama, libXrandr, libXrender, libpulseaudio ? null
-, libXi ? null, libXext, libXfixes, freetype, openssl
-, alsaLib, libGLU, zlib, yasm ? null }:
+{ stdenv, lib, fetchFromGitHub, scons, pkg-config, libudev, libX11
+, libXcursor , libXinerama, libXrandr, libXrender, libpulseaudio
+, libXi, libXext, libXfixes, freetype, openssl
+, alsaLib, libGLU, zlib, yasm
+, withUdev ? true
+}:
 
 let
   options = {
     touch = libXi != null;
     pulseaudio = false;
-    udev = libudev != null;
+    udev = withUdev;
   };
 in stdenv.mkDerivation rec {
   pname = "godot";
