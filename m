From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jackline: init
Date: Sun, 19 Sep 2021 21:30:34 +0000
Message-ID: <138576.patch.36ee7490fb9e@nixpkgs.nixlore.dev>
In-Reply-To: <138576@nixpkgs.nixlore.dev>
References: <138576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138576/commits/36ee7490fb9e19420d2689c6642670b45b8b967a
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new services.jackline module allows using the already packaged
jackline XMPP client in an interactive screen session. The module's
design is heavily inspired by the weechat module, which also provides a
screen session, just for weechat.
---
 .../from_md/release-notes/rl-2111.section.xml |  7 ++
 .../manual/release-notes/rl-2111.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/jackline.nix      | 82 +++++++++++++++++++
 4 files changed, 92 insertions(+)
 create mode 100644 nixos/modules/services/misc/jackline.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 07af72ea8d9e..5648b02215b8 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -287,6 +287,13 @@
           <link linkend="opt-programs.pantheon-tweaks.enable">programs.pantheon-tweaks</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/hannesm/jackline">jackline</link>,
+          a minimalistic secure XMPP client in OCaml. Available as
+          <link linkend="opt-services.jackline.enable">services.jackline</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-incompatibilities">
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 586955057bdc..f39b37d9fd92 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -90,6 +90,8 @@ subsonic-compatible api. Available as [navidrome](#opt-services.navidrome.enable
 
 - [pantheon-tweaks](https://github.com/pantheon-tweaks/pantheon-tweaks), an unofficial system settings panel for Pantheon. Available as [programs.pantheon-tweaks](#opt-programs.pantheon-tweaks.enable).
 
+- [jackline](https://github.com/hannesm/jackline), a minimalistic secure XMPP client in OCaml. Available as [services.jackline](#opt-services.jackline.enable).
+
 ## Backward Incompatibilities {#sec-release-21.11-incompatibilities}
 
 - The `security.wrappers` option now requires to always specify an owner, group and whether the setuid/setgid bit should be set.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b07b30c8c3e0..3d11b4340170 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -528,6 +528,7 @@
   ./services/misc/ihaskell.nix
   ./services/misc/irkerd.nix
   ./services/misc/jackett.nix
+  ./services/misc/jackline.nix
   ./services/misc/jellyfin.nix
   ./services/misc/klipper.nix
   ./services/misc/logkeys.nix
diff --git a/nixos/modules/services/misc/jackline.nix b/nixos/modules/services/misc/jackline.nix
new file mode 100644
index 000000000000..63a0060584c6
--- /dev/null
+++ b/nixos/modules/services/misc/jackline.nix
@@ -0,0 +1,82 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.jackline;
+in {
+  options.services.jackline = {
+    enable = mkOption {
+      description = ''
+        Whether to enable jackline, a minimalistic secure XMPP client in OCaml.
+
+        By doing so, jackline will be run in a screen session. One can attach
+        this session via <literal>sudo -u jackline screen -x jackline-screen</literal>.
+      '';
+      type = types.bool;
+      default = false;
+      example = true;
+    };
+
+    root = mkOption {
+      description = "Jackline state directory.";
+      type = types.str;
+      default = "/var/lib/jackline";
+    };
+
+    sessionName = mkOption {
+      description = "Name of the `screen' session for jackline.";
+      default = "jackline-screen";
+      type = types.str;
+    };
+
+    package = mkOption {
+      type = types.package;
+      description = "Package that should be used for jackline.";
+      default = pkgs.jackline;
+      defaultText = "pkgs.jackline";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users = {
+      groups.jackline = {};
+
+      users.jackline = {
+        createHome = true;
+        group = "jackline";
+        home = cfg.root;
+        isSystemUser = true;
+      };
+    };
+
+    security.wrappers.screen = {
+      setuid = true;
+      owner = "root";
+      group = "root";
+      source = "${pkgs.screen}/bin/screen";
+    };
+
+    systemd.services.jackline = {
+      description = "jackline, a minimalistic secure XMPP client in OCaml";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        Type = "exec";
+        ExecStart = "${config.security.wrapperDir}/screen -Dm -S ${cfg.sessionName} ${cfg.package}/bin/jackline";
+
+        User = "jackline";
+        Group = "jackline";
+
+        RemainAfterExit = "yes";
+
+        ProtectSystem = "strict";
+        ReadWritePaths = "${cfg.root} /tmp/screens/";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ oxzi ];
+}
