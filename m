From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox: added support for enableFirefoxPwa config
Date: Sun, 12 Feb 2023 02:07:49 +0000
Message-ID: <215905.patch.8fe2a3cacddb@nixpkgs.nixlore.dev>
In-Reply-To: <215905@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905/commits/8fe2a3cacddbde1a84c2b6a0e68168ae5177be94
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/wrapper.nix            | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 68f547d1f95a..b36ec9b35e0f 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -5,7 +5,7 @@
 ## various stuff that can be plugged in
 , ffmpeg_5, xorg, alsa-lib, libpulseaudio, libcanberra-gtk3, libglvnd, libnotify, opensc
 , gnome/*.gnome-shell*/
-, browserpass, gnome-browser-connector, uget-integrator, plasma5Packages, bukubrow, pipewire
+, browserpass, gnome-browser-connector, uget-integrator, plasma5Packages, bukubrow, pipewire, firefoxpwa
 , tridactyl-native
 , fx-cast-bridge
 , keepassxc
@@ -78,6 +78,7 @@ let
           ++ deprecatedNativeMessagingHost "enableGnomeExtensions" gnome-browser-connector
           ++ deprecatedNativeMessagingHost "enableUgetIntegrator" uget-integrator
           ++ deprecatedNativeMessagingHost "enablePlasmaBrowserIntegration" plasma5Packages.plasma-browser-integration
+          ++ lib.optional (cfg.enableFirefoxPwa or false) firefoxpwa.unwrapped # firefoxpwa needs to be in PATH too, so we cannot deprecate this option
           ++ deprecatedNativeMessagingHost "enableFXCastBridge" fx-cast-bridge
           ++ deprecatedNativeMessagingHost "enableKeePassXC" keepassxc
           ++ (if extraNativeMessagingHosts != []
@@ -244,7 +245,6 @@ let
       nativeBuildInputs = [ makeWrapper lndir jq ];
       buildInputs = [ browser.gtk3 ];
 
-
       buildCommand = ''
         if [ ! -x "${browser}/bin/${applicationName}" ]
         then
@@ -406,6 +406,12 @@ let
         #   END EXTRA PREF CHANGES  #
         #                           #
         #############################
+        ${lib.optionalString (cfg.enableFirefoxPwa or false) ''
+          # firefoxpwa needs to be in PATH too to have the generated .desktop entries working
+          makeWrapper ${firefoxpwa.fhs}/bin/firefoxpwa $out/bin/firefoxpwa \
+          --prefix LD_LIBRARY_PATH ':' "$libs" \
+          --suffix-each GTK_PATH ':' "$gtk_modules"
+        ''}
       '';
 
       preferLocalBuild = true;
