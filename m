From: "Nathan Ringo" <nathan@remexre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: make kbrequest target configurable
Date: Sun, 17 Jul 2022 01:15:36 +0000
Message-ID: <181783.patch.5864c0ef84cc@nixpkgs.nixlore.dev>
In-Reply-To: <181783@nixpkgs.nixlore.dev>
References: <181783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181783/commits/5864c0ef84cc5a0d4063e67a6d8c85f0476e7206
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix             | 2 +-
 nixos/modules/system/boot/systemd.nix | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 16ec47df3a46..6c24c979c0fe 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -234,7 +234,7 @@ in rec {
         # Stupid misc. symlinks.
         ln -s ${cfg.defaultUnit} $out/default.target
         ln -s ${cfg.ctrlAltDelUnit} $out/ctrl-alt-del.target
-        ln -s rescue.target $out/kbrequest.target
+        ln -s ${cfg.kbrequestUnit} $out/kbrequest.target
 
         mkdir -p $out/getty.target.wants/
         ln -s ../autovt@tty1.service $out/getty.target.wants/
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 645fbc2b713a..414ef6baef4a 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -285,6 +285,15 @@ in
       '';
     };
 
+    systemd.kbrequestUnit = mkOption {
+      default = "rescue.target";
+      type = types.str;
+      example = "rescue.target";
+      description = ''
+        Target that should be started when Alt-Up is pressed.
+      '';
+    };
+
     systemd.globalEnvironment = mkOption {
       type = with types; attrsOf (nullOr (oneOf [ str path package ]));
       default = {};
