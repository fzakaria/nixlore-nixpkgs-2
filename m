From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prosody: add services.prosody.environmentFile
Date: Mon, 09 Oct 2023 15:09:20 +0000
Message-ID: <260006.patch.206f81df4028@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006/commits/206f81df4028f2fa8b5e9e0351ba0dbaa7e30a52
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dominique Martinet <asmadeus@codewreck.org>
---
 nixos/modules/services/networking/prosody.nix | 30 ++++++++++++++++---
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 9bb7292b9c14..8a48f329e99a 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -261,6 +261,21 @@ in
       '';
     };
 
+    environmentFile = mkOption {
+      type = with types; nullOr path;
+      default = null;
+      description = mdDoc ''
+        File which may contain secrets in the format of an EnvironmentFile as described
+        by systemd.exec(5). Variables here can be used in the Prosody configuration
+        file by prefixing the environment variable name with `ENV_` in the configuration.
+
+        ::: {.note}
+        Environment variables in this file should *not* begin with an `ENV_` prefix, only
+        when referenced in the Prosody configuration file.
+        :::
+      '';
+    };
+
     openFirewall = mkOption {
       type = types.bool;
       default = false;
@@ -305,13 +320,19 @@ in
       description = mdDoc ''
         Values specified here are applied to the whole server, and are the default for all
         virtual hosts. Refer to <https://prosody.im/doc/configure> for additional details.
+
+        ::: {.note}
+        It's also possible to refer to environment variables (defined in
+        [services.prosody.environmentFile](#opt-services.prosody.environmentFile)) using the
+        syntax `"ENV_VARIABLE_NAME"` where the environment file contains a `VARIABLE_NAME` entry.
+        :::
       '';
       example = literalExpression ''
         {
-          disco_items = [
-            [ "channels.example.net" "Public channels" ]
-            [ "irc.jabberfr.org" "A public IRC gateway using biboumi" ]
-          ];
+          modules_enabled = [ "turn_external" ];
+          turn_external_host = "turn.example.com";
+          turn_external_port = 3478;
+          turn_external_secret = "ENV_TURN_EXTERNAL_SECRET";
         }
       '';
     };
@@ -653,6 +674,7 @@ in
           PIDFile = cfg.settings.pidfile;
           ExecStart = "${cfg.package}/bin/prosodyctl start";
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
 
           MemoryDenyWriteExecute = true;
           PrivateDevices = true;
