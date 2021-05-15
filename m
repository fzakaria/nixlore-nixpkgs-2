From: "Rob Whitaker" <dev@robwhitaker.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Build Godot with libudev if it is available
Date: Sat, 15 May 2021 15:52:50 +0000
Message-ID: <123126.patch.b2d7c0866691@nixpkgs.nixlore.dev>
In-Reply-To: <123126@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126/commits/b2d7c08666914e637cd8a51c8a300caae717b313
X-GitHub-Login: robwhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/default.nix              |  8 ++++----
 .../tools/godot/pkg_config_additions.patch            | 11 ++++++++++-
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 15fec6060d71..0b4ae87ccb5e 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, lib, fetchFromGitHub, scons, pkg-config, libX11, libXcursor
-, libXinerama, libXrandr, libXrender, libpulseaudio ? null
+{ stdenv, lib, fetchFromGitHub, scons, pkg-config, libudev ? null, libX11
+, libXcursor , libXinerama, libXrandr, libXrender, libpulseaudio ? null
 , libXi ? null, libXext, libXfixes, freetype, openssl
 , alsaLib, libGLU, zlib, yasm ? null }:
 
@@ -7,7 +7,7 @@ let
   options = {
     touch = libXi != null;
     pulseaudio = false;
-    udev = false;
+    udev = libudev != null;
   };
 in stdenv.mkDerivation rec {
   pname = "godot";
@@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    scons libX11 libXcursor libXinerama libXrandr libXrender
+    scons libudev libX11 libXcursor libXinerama libXrandr libXrender
     libXi libXext libXfixes freetype openssl alsaLib libpulseaudio
     libGLU zlib yasm
   ];
diff --git a/pkgs/development/tools/godot/pkg_config_additions.patch b/pkgs/development/tools/godot/pkg_config_additions.patch
index c94333333820..f5ab667f1808 100644
--- a/pkgs/development/tools/godot/pkg_config_additions.patch
+++ b/pkgs/development/tools/godot/pkg_config_additions.patch
@@ -1,5 +1,5 @@
 diff --git a/platform/x11/detect.py b/platform/x11/detect.py
-index 91652aad55..e1cff3a4f2 100644
+index 91652aad55..d12389f9f2 100644
 --- a/platform/x11/detect.py
 +++ b/platform/x11/detect.py
 @@ -218,6 +218,11 @@ def configure(env):
@@ -21,3 +21,12 @@ index 91652aad55..e1cff3a4f2 100644
 +        env.ParseConfig("pkg-config alsa --cflags --libs")
      else:
          print("ALSA libraries not found, disabling driver")
+
+@@ -340,6 +346,7 @@ def configure(env):
+             if os.system("pkg-config --exists libudev") == 0:  # 0 means found
+                 print("Enabling udev support")
+                 env.Append(CPPDEFINES=["UDEV_ENABLED"])
++                env.ParseConfig("pkg-config libudev --cflags --libs")
+             else:
+                 print("libudev development libraries not found, disabling udev support")
+     else:
