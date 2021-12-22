From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: validate /etc/tmpfiles.d content
Date: Wed, 22 Dec 2021 20:45:38 +0000
Message-ID: <151826.patch.6c946836b47f@nixpkgs.nixlore.dev>
In-Reply-To: <151826@nixpkgs.nixlore.dev>
References: <151826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151826/commits/6c946836b47ff6267dbb474cc83413c0f2493026
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index ec5dea075bbc..5f63bbb8d435 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -756,6 +756,12 @@ in
       '';
     };
 
+    systemd.tmpfiles.validateConfig = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Validate the syntax of tmpfiles rules at build time.";
+    };
+
     systemd.tmpfiles.rules = mkOption {
       type = types.listOf types.str;
       default = [];
@@ -1050,7 +1056,14 @@ in
           done
         '' + concatMapStrings (name: optionalString (hasPrefix "tmpfiles.d/" name) ''
           rm -f $out/${removePrefix "tmpfiles.d/" name}
-        '') config.system.build.etc.passthru.targets;
+        '') config.system.build.etc.passthru.targets
+        + optionalString cfg.tmpfiles.validateConfig ''
+          for file in $out/*.conf; do
+            echo validating $file
+            # --exclude-prefix / allows to run systemd-tmpfiles without touching the fs but still after parsing config
+            ${cfg.package}/bin/systemd-tmpfiles --create --exclude-prefix / $file
+          done
+        '';
       }) + "/*";
 
       "systemd/system-generators" = { source = hooks "generators" cfg.generators; };
