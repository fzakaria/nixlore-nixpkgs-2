From: "Paul Mulders" <justinkb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdm service module: make /run/gdm/.config/monitors.xml configurable
Date: Mon, 24 Apr 2023 14:14:33 +0000
Message-ID: <227963.patch.bacb85b22b55@nixpkgs.nixlore.dev>
In-Reply-To: <227963@nixpkgs.nixlore.dev>
References: <227963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227963/commits/bacb85b22b55532430afadb5f7c2a9c05c95e2dd
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/gdm.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index f8f82bda3fa4..ccf754847a32 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -32,6 +32,10 @@ let
     load-module module-position-event-sounds
   '';
 
+  monitorsXmlFile = if cfg.gdm.monitorsXml != null then
+                    pkgs.writeText "monitors.xml" cfg.gdm.monitorsXml
+                    else null;
+
   defaultSessionName = config.services.xserver.displayManager.defaultSession;
 
   setSessionScript = pkgs.callPackage ./account-service-util.nix { };
@@ -109,6 +113,16 @@ in
         '';
       };
 
+      monitorsXml = mkOption {
+        default = null;
+        type = types.nullOr types.lines;
+        description = lib.mdDoc ''
+          Contents of {file}`.config/monitors.xml` inside {file}`/run/gdm`.
+          This is typically used to specify the same monitor configuration as
+          has been created by a desktop manager display configuration program.
+        '';
+      };
+
     };
 
   };
@@ -162,6 +176,8 @@ in
 
     systemd.tmpfiles.rules = [
       "d /run/gdm/.config 0711 gdm gdm"
+    ] ++ optionals (monitorsXmlFile != null) [
+      "L+ /run/gdm/.config/${monitorsXmlFile.name} - - - - ${monitorsXmlFile}"
     ] ++ optionals config.hardware.pulseaudio.enable [
       "d /run/gdm/.config/pulse 0711 gdm gdm"
       "L+ /run/gdm/.config/pulse/${pulseConfig.name} - - - - ${pulseConfig}"
