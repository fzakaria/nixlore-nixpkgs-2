From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alsa: added sound.hdaJackRetask option
Date: Mon, 10 May 2021 22:21:35 +0000
Message-ID: <122497.patch.6e38b1773712@nixpkgs.nixlore.dev>
In-Reply-To: <122497@nixpkgs.nixlore.dev>
References: <122497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122497/commits/6e38b1773712dcd752c6c6512820a9c6e4711135
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 47 +++++++++++++++++++++++++--
 1 file changed, 44 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index aff3fe2ba42d..e46ef9e73dbd 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -9,6 +9,9 @@ let
 
   pulseaudioEnabled = config.hardware.pulseaudio.enable;
 
+
+  snd = "/sys/class/sound/hwC2D0";
+
 in
 
 {
@@ -77,6 +80,23 @@ in
           '';
         };
 
+        hdaJackRetask = mkOption {
+          description = ''
+            Description of the pins config to override the firmware defaults.
+            See https://www.kernel.org/doc/html/v5.11/sound/hd-audio/notes.html#speaker-and-headphone-output
+            for ulterior details.
+          '';
+          default = {};
+          type = with types;attrsOf str;
+          example = literalExample ''
+            {
+              "0x14" = "0x90170152";
+              "0x19" = "0x03a19020";
+              "0x1e" = "0x90170151";
+            }
+          '';
+        };
+
       };
 
     };
@@ -99,7 +119,8 @@ in
     boot.kernelModules = optional config.sound.enableOSSEmulation "snd_pcm_oss";
 
     systemd.services.alsa-store =
-      { description = "Store Sound Card State";
+      {
+        description = "Store Sound Card State";
         wantedBy = [ "multi-user.target" ];
         unitConfig.RequiresMountsFor = "/var/lib/alsa";
         unitConfig.ConditionVirtualization = "!systemd-nspawn";
@@ -111,11 +132,31 @@ in
         };
       };
 
+    systemd.services.hdaJackRetask = mkIf (cfg.hdaJackRetask != {}) {
+      wantedBy = [ "multi-user.target" "pulseaudio.service" ];
+      before = [ "multi-user.target" "pulseaudio.service" ];
+
+      script = ''
+        (
+          ${concatStrings (mapAttrsToList (n: v: "echo ${n} ${v}\n") cfg.hdaJackRetask)}
+        )>${snd}/user_pin_configs
+        echo 1 > ${snd}/reconfig
+      '';
+      serviceConfig = {
+        Type = "oneshot";
+        Restart = "on-failure";
+      };
+    };
+
+    systemd.paths.hdaJackRetask = mkIf (cfg.hdaJackRetask != {}) {
+      pathConfig.PathExists = snd;
+    };
+
     services.actkbd = mkIf config.sound.mediaKeys.enable {
       enable = true;
       bindings = [
         # "Mute" media key
-        { keys = [ 113 ]; events = [ "key" ];       command = "${alsaUtils}/bin/amixer -q set Master toggle"; }
+        { keys = [ 113 ]; events = [ "key" ]; command = "${alsaUtils}/bin/amixer -q set Master toggle"; }
 
         # "Lower Volume" media key
         { keys = [ 114 ]; events = [ "key" "rep" ]; command = "${alsaUtils}/bin/amixer -q set Master ${config.sound.mediaKeys.volumeStep}- unmute"; }
@@ -124,7 +165,7 @@ in
         { keys = [ 115 ]; events = [ "key" "rep" ]; command = "${alsaUtils}/bin/amixer -q set Master ${config.sound.mediaKeys.volumeStep}+ unmute"; }
 
         # "Mic Mute" media key
-        { keys = [ 190 ]; events = [ "key" ];       command = "${alsaUtils}/bin/amixer -q set Capture toggle"; }
+        { keys = [ 190 ]; events = [ "key" ]; command = "${alsaUtils}/bin/amixer -q set Capture toggle"; }
       ];
     };
 
