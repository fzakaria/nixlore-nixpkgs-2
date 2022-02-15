From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] soundux: unvendor libraries
Date: Tue, 15 Feb 2022 15:42:18 +0000
Message-ID: <160181.patch.4217491b32a7@nixpkgs.nixlore.dev>
In-Reply-To: <160181@nixpkgs.nixlore.dev>
References: <160181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160181/commits/4217491b32a7b1ccfcdf3bcd727da27841f62632
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/soundux/default.nix | 22 ++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
index 75fc9227dd02..eb289590ec72 100644
--- a/pkgs/applications/audio/soundux/default.nix
+++ b/pkgs/applications/audio/soundux/default.nix
@@ -7,14 +7,23 @@
 , makeWrapper
 , wrapGAppsHook
 , libappindicator-gtk3
+, pcre
 , openssl
 , pipewire
 , pulseaudio
 , webkitgtk
 , xorg
+, utillinux
 , libpulseaudio
 , libwnck3
 , makeDesktopItem
+, libselinux
+, libsepol
+, libthai
+, libdatrie
+, libxkbcommon
+, epoxy
+, dbus_tools
 , downloaderSupport ? true
 , ffmpeg
 , youtube-dl
@@ -67,17 +76,28 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libappindicator-gtk3
     openssl
+    libselinux
+    libsepol
+    libthai
+    libdatrie
+    utillinux
+    pcre
     pipewire
     pulseaudio
     webkitgtk
     xorg.libX11
     xorg.libXtst
+    xorg.libXdmcp
+    libxkbcommon
+    epoxy
+    dbus_tools
   ];
 
   meta = with lib; {
     homepage = "https://soundux.rocks/";
-    description = "A cross-platform soundboard";
+    description = "cross-platform soundboard";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ dandellion ];
   };
 }
