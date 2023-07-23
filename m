From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma5: don't manually set runUsingSystemd if it's enabled
Date: Sun, 23 Jul 2023 07:15:27 +0000
Message-ID: <244985.patch.ad0b162c9d05@nixpkgs.nixlore.dev>
In-Reply-To: <244985@nixpkgs.nixlore.dev>
References: <244985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244985/commits/ad0b162c9d053ec5165fcffab29df8e07ddcd110
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the default anyway, and the knob will be deprecated at some point,
so prepare for that.
---
 .../services/x11/desktop-managers/plasma5.nix | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 38f932ffb420..e3efaa75a00b 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -443,18 +443,15 @@ in
           ];
       in requiredPackages ++ utils.removePackagesByName optionalPackages config.environment.plasma5.excludePackages;
 
-      systemd.user.services = {
-        plasma-run-with-systemd = {
-          description = "Run KDE Plasma via systemd";
-          wantedBy = [ "basic.target" ];
-          serviceConfig.Type = "oneshot";
-          script = ''
-            ${set_XDG_CONFIG_HOME}
-
-            ${kdeFrameworks.kconfig}/bin/kwriteconfig5 \
-              --file startkderc --group General --key systemdBoot ${lib.boolToString cfg.runUsingSystemd}
-          '';
-        };
+      systemd.user.services.plasma-run-without-systemd = lib.mkIf (!cfg.runUsingSystemd) {
+        description = "Disable KDE Plasma systemd startup";
+        wantedBy = [ "basic.target" ];
+        serviceConfig.Type = "oneshot";
+        script = ''
+          ${set_XDG_CONFIG_HOME}
+
+          ${kdeFrameworks.kconfig}/bin/kwriteconfig5 --file startkderc --group General --key systemdBoot false
+        '';
       };
     })
 
