From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: add withDefaultFonts argument
Date: Fri, 27 May 2022 14:42:12 +0000
Message-ID: <174950.patch.077503988450@nixpkgs.nixlore.dev>
In-Reply-To: <174950@nixpkgs.nixlore.dev>
References: <174950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174950/commits/07750398845047abce9e35b853fc380e7ad82123
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, using Chromium within the Nix sandbox can crash due to a
lack of fonts, since fonts are implicitly discovered from /etc/fonts,
which does not exist inside of the Nix sandbox. This commit also adds an
alias called chromiumWithFonts
---
 pkgs/applications/networking/browsers/chromium/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix                            | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 5bd24faafe40..d0a657bd0e63 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -3,6 +3,7 @@
 , glib, gtk3, gnome, gsettings-desktop-schemas, gn, fetchgit
 , libva, pipewire, wayland
 , gcc, nspr, nss, runCommand
+, fontconfig, roboto, twitter-color-emoji, makeFontsConf
 , lib
 
 # package customization
@@ -13,6 +14,7 @@
 , ungoogled ? false # Whether to build chromium or ungoogled-chromium
 , cupsSupport ? true
 , pulseSupport ? config.pulseaudio or stdenv.isLinux
+, withDefaultFonts ? false
 , commandLineArgs ? ""
 }:
 
@@ -176,12 +178,15 @@ in stdenv.mkDerivation {
   buildCommand = let
     browserBinary = "${chromiumWV}/libexec/chromium/chromium";
     libPath = lib.makeLibraryPath [ libva pipewire wayland gtk3 ];
+    defaultFonts = "${makeFontsConf { fontDirectories = [ twitter-color-emoji roboto ]; }}";
+    useDefaultFonts = (lib.optionalString withDefaultFonts "'FONTCONFIG_FILE' '${defaultFonts}'");
 
   in with lib; ''
     mkdir -p "$out/bin"
 
     makeWrapper "${browserBinary}" "$out/bin/chromium" \
       --add-flags ${escapeShellArg commandLineArgs} \
+      --set ${useDefaultFonts} \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
 
     ed -v -s "$out/bin/chromium" << EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d16d3298d1f..14683e3e15a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25589,6 +25589,8 @@ with pkgs;
 
   chromiumDev = lowPrio (chromium.override { channel = "dev"; });
 
+  chromiumWithFonts = lowPrio (chromium.override { withDefaultFonts = true; });
+
   chuck = callPackage ../applications/audio/chuck {
     inherit (darwin.apple_sdk.frameworks) AppKit Carbon CoreAudio CoreMIDI CoreServices Kernel;
   };
