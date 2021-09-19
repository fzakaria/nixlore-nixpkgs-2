From: "Nate Gay" <email@n8.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nesthub: init
Date: Sun, 19 Sep 2021 23:46:35 +0000
Message-ID: <138592.patch.64664c9658c1@nixpkgs.nixlore.dev>
In-Reply-To: <138592@nixpkgs.nixlore.dev>
References: <138592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138592/commits/64664c9658c184ecc97f693435d333a50e54c7eb
X-GitHub-Login: nateinaction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml |  7 ++++
 .../manual/release-notes/rl-2111.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/nesthub.nix       | 34 +++++++++++++++++++
 4 files changed, 44 insertions(+)
 create mode 100644 nixos/modules/services/misc/nesthub.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 07af72ea8d9e..be7500f9f0d9 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -287,6 +287,13 @@
           <link linkend="opt-programs.pantheon-tweaks.enable">programs.pantheon-tweaks</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/yangl1996/nesthub">nesthub</link>,
+          HomeKit bridge for Nest thermostats. Available as
+          <link xlink:href="options.html#opt-services.nesthub.enable">services.nesthub</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-incompatibilities">
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 586955057bdc..c9d2b6189c15 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -90,6 +90,8 @@ subsonic-compatible api. Available as [navidrome](#opt-services.navidrome.enable
 
 - [pantheon-tweaks](https://github.com/pantheon-tweaks/pantheon-tweaks), an unofficial system settings panel for Pantheon. Available as [programs.pantheon-tweaks](#opt-programs.pantheon-tweaks.enable).
 
+- [nesthub](https://github.com/yangl1996/nesthub), HomeKit bridge for Nest thermostats. Available as [services.nesthub](options.html#opt-services.nesthub.enable).
+
 ## Backward Incompatibilities {#sec-release-21.11-incompatibilities}
 
 - The `security.wrappers` option now requires to always specify an owner, group and whether the setuid/setgid bit should be set.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b07b30c8c3e0..936e122fcff2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -547,6 +547,7 @@
   ./services/misc/mwlib.nix
   ./services/misc/mx-puppet-discord.nix
   ./services/misc/n8n.nix
+  ./services/misc/nesthub.nix
   ./services/misc/nitter.nix
   ./services/misc/nix-daemon.nix
   ./services/misc/nix-gc.nix
diff --git a/nixos/modules/services/misc/nesthub.nix b/nixos/modules/services/misc/nesthub.nix
new file mode 100644
index 000000000000..a48cb84735b4
--- /dev/null
+++ b/nixos/modules/services/misc/nesthub.nix
@@ -0,0 +1,34 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.nesthub;
+in {
+  options = {
+    services.nesthub = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable the Nesthub service.";
+      };
+      configPath = mkOption {
+        type = types.str;
+        default = "/var/lib/nesthub/config.json";
+        description = "Path to the config file.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.nesthub = {
+      description = "Nesthub Homekit bridge for Nest thermostats";
+      serviceConfig = {
+        ExecStart = "${pkgs.nesthub}/bin/nesthub -config ${config.services.nesthub.configPath}";
+      };
+      after = [ "network.online" ];
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
+
