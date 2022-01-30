From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] assertions: support32Bit no longer supported
Date: Sun, 30 Jan 2022 04:11:40 +0000
Message-ID: <157352.patch.404138fad74d@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352/commits/404138fad74defff7922378256ae024eacffa8b9
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/jack.nix                | 12 ++++++++++++
 .../modules/services/desktops/pipewire/pipewire.nix  |  5 +++++
 2 files changed, 17 insertions(+)

diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
index cf5c0ab80a3f..f2ccd73ed382 100644
--- a/nixos/modules/services/audio/jack.nix
+++ b/nixos/modules/services/audio/jack.nix
@@ -60,6 +60,14 @@ in {
             Route audio to/from generic ALSA-using applications using ALSA JACK PCM plugin.
           '';
         };
+
+        support32Bit = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            This option is no longer supported, and will eventually be removed.
+          '';
+        };
       };
 
       loopback = {
@@ -205,6 +213,10 @@ in {
           assertion = !(cfg.alsa.enable && cfg.loopback.enable);
           message = "For JACK both alsa and loopback options shouldn't be used at the same time.";
         }
+        {
+          assertion = !cfg.alsa.support32Bit;
+          message = "`services.jack.alsa.support32Bit` is no longer supported.";
+        }
       ];
 
       users.users.jackaudio = {
diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index fea4424de155..1a3ef1e7954f 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -112,6 +112,7 @@ in {
 
       alsa = {
         enable = mkEnableOption "ALSA support";
+        support32Bit = mkEnableOption "This option is no longer supported, and will eventually be removed";
       };
 
       jack = {
@@ -152,6 +153,10 @@ in {
         assertion = cfg.jack.enable -> !config.services.jack.jackd.enable;
         message = "PipeWire based JACK emulation doesn't use the JACK service. This option requires `services.jack.jackd.enable` to be set to false";
       }
+      {
+        assertion = !cfg.alsa.support32Bit;
+        message = "`services.pipewire.alsa.support32Bit` is no longer supported.";
+      }
     ];
 
     environment.systemPackages = [ cfg.package ]
