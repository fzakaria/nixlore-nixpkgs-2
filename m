From: "Stan Drozd" <drozdziak1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mjpg-streamer: Extend options for multiple inputs
Date: Sat, 31 Jul 2021 14:38:51 +0000
Message-ID: <132224.patch.d5625b399140@nixpkgs.nixlore.dev>
In-Reply-To: <132224@nixpkgs.nixlore.dev>
References: <132224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132224/commits/d5625b399140e73a60aee15feb4a44d92e465c37
X-GitHub-Login: drozdziak1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/mjpg-streamer.nix     | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/mjpg-streamer.nix b/nixos/modules/services/networking/mjpg-streamer.nix
index dbc35e2e71c0..c9b2cec313e7 100644
--- a/nixos/modules/services/networking/mjpg-streamer.nix
+++ b/nixos/modules/services/networking/mjpg-streamer.nix
@@ -6,7 +6,8 @@ let
 
   cfg = config.services.mjpg-streamer;
 
-in {
+in
+{
 
   options = {
 
@@ -14,11 +15,12 @@ in {
 
       enable = mkEnableOption "mjpg-streamer webcam streamer";
 
-      inputPlugin = mkOption {
-        type = types.str;
-        default = "input_uvc.so";
+      inputPlugins = mkOption {
+        type = types.nonEmptyListOf types.str;
+        default = [ "input_uvc.so" ];
+        example = ["input_uvc.so -d /dev/video1" "input_uvc.so -d /dev/video2"];
         description = ''
-          Input plugin. See plugins documentation for more information.
+          Input plugins. See plugins documentation for more information.
         '';
       };
 
@@ -67,12 +69,14 @@ in {
         RestartSec = 1;
       };
 
-      script = ''
-        IPLUGIN="${cfg.inputPlugin}"
-        OPLUGIN="${cfg.outputPlugin}"
-        OPLUGIN="''${OPLUGIN//@www@/${pkgs.mjpg-streamer}/share/mjpg-streamer/www}"
-        exec ${pkgs.mjpg-streamer}/bin/mjpg_streamer -i "$IPLUGIN" -o "$OPLUGIN"
-      '';
+      script = let
+        inputPlugins = foldr (input: acc: "-i \"" + input + "\" " + acc) "" cfg.inputPlugins;
+      in
+        ''
+          OPLUGIN='${cfg.outputPlugin}'
+          OPLUGIN="''${OPLUGIN//@www@/${pkgs.mjpg-streamer}/share/mjpg-streamer/www}"
+          exec ${pkgs.mjpg-streamer}/bin/mjpg_streamer ${inputPlugins} -o "$OPLUGIN"
+        '';
     };
 
   };
