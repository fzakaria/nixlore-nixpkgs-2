From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/87] pipewire: 0.3.71 -> 0.3.72
Date: Thu, 29 Jun 2023 20:50:09 +0000
Message-ID: <240603.patch.0feb32794a52@nixpkgs.nixlore.dev>
In-Reply-To: <240603@nixpkgs.nixlore.dev>
References: <240603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240603/commits/0feb32794a52d271b13b9a131f7629ecc8bc7659
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pipewire/pipewire/-/compare/0.3.71...0.3.72
---
 pkgs/development/libraries/pipewire/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 2e60f72a40d5..a00cc525cd60 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -66,6 +66,7 @@
 , mysofaSupport ? true
 , libmysofa
 , tinycompress
+, ffado
 }:
 
 let
@@ -73,7 +74,7 @@ let
 
   self = stdenv.mkDerivation rec {
     pname = "pipewire";
-    version = "0.3.71";
+    version = "0.3.72";
 
     outputs = [
       "out"
@@ -91,7 +92,7 @@ let
       owner = "pipewire";
       repo = "pipewire";
       rev = version;
-      sha256 = "sha256-NPYWl+WeI/z70gNHX1BAKslGFX634D7XrV04vuJgGOo=";
+      sha256 = "sha256-AbATW+uRU4HcYHxvqigqdRwZyLln3yc/hpgWDQ50cPs=";
     };
 
     patches = [
@@ -126,6 +127,7 @@ let
     buildInputs = [
       alsa-lib
       dbus
+      ffado
       glib
       libjack2
       libusb1
@@ -221,6 +223,7 @@ let
 
     meta = with lib; {
       description = "Server and user space API to deal with multimedia pipelines";
+      changelog = "https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/${version}";
       homepage = "https://pipewire.org/";
       license = licenses.mit;
       platforms = platforms.linux;
