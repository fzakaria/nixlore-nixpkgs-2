From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: fix dylib issue on darwin
Date: Fri, 16 Dec 2022 16:36:44 +0000
Message-ID: <206426.patch.df4ce7a97e9a@nixpkgs.nixlore.dev>
In-Reply-To: <206426@nixpkgs.nixlore.dev>
References: <206426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206426/commits/df4ce7a97e9af861c1c8e17dcc454557714b637f
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index d5258f8121f0..9486a2bc3c38 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -153,6 +153,11 @@ let
           --replace kAudioHardwareServiceDeviceProperty_Virtual{Main,Master}Volume
       '';
 
+      # Fix strange issue where the dylib path is doubled
+      postFixup = lib.optionalString stdenv.isDarwin ''
+        install_name_tool -change ${fluidsynth}/${fluidsynth}/lib/libfluidsynth.3.dylib ${fluidsynth}/lib/libfluidsynth.3.dylib $out/bin/mpd
+      '';
+
       # Otherwise, the meson log says:
       #
       #    Program zip found: NO
