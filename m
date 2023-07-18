From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/whisparr: initial commit
Date: Tue, 18 Jul 2023 15:05:52 +0000
Message-ID: <244172.patch.d6d7fe94d446@nixpkgs.nixlore.dev>
In-Reply-To: <244172@nixpkgs.nixlore.dev>
References: <244172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244172/commits/d6d7fe94d4465d8e507a36ae9a8f1cd58914a721
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 +
 nixos/modules/misc/ids.nix                    |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/whisparr.nix      | 73 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/whisparr.nix                      | 19 +++++
 6 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/services/misc/whisparr.nix
 create mode 100644 nixos/tests/whisparr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 73ccad6714df..b712d949b4cf 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -83,6 +83,8 @@
 
 - [FlareSolverr](https://github.com/FlareSolverr/FlareSolverr), a proxy server to bypass Cloudflare protection. Available as [services.flaresolverr](#opt-services.flaresolverr.enable).
 
+- [Whisparr](https://wiki.servarr.com/en/whisparr), an adult movie collection manager for Usenet and BitTorrent users. Available as [services.whisparr](#opt-services.whisparr.enable).
+
 - [Gancio](https://gancio.org/), a shared agenda for local communities. Available as [services.gancio](#opt-services.gancio.enable).
 
 - [Goatcounter](https://www.goatcounter.com/), an easy web analytics platform with no tracking of personal data. Available as [services.goatcounter](options.html#opt-services.goatcocunter.enable).
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 814ee77c0119..d1347766420a 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -355,6 +355,7 @@ in
       rstudio-server = 324;
       localtimed = 325;
       automatic-timezoned = 326;
+      whisparr = 328;
 
       # When adding a uid, make sure it doesn't match an existing gid.
       #
@@ -683,6 +684,7 @@ in
       localtimed = 325;
       automatic-timezoned = 326;
       uinput = 327;
+      whisparr = 328;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0537dbf3ad1c..500b60cabf1d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -869,6 +869,7 @@
   ./services/misc/wastebin.nix
   ./services/misc/weechat.nix
   ./services/misc/workout-tracker.nix
+  ./services/misc/whisparr.nix
   ./services/misc/xmrig.nix
   ./services/misc/zoneminder.nix
   ./services/misc/zookeeper.nix
diff --git a/nixos/modules/services/misc/whisparr.nix b/nixos/modules/services/misc/whisparr.nix
new file mode 100644
index 000000000000..8594a682ec9f
--- /dev/null
+++ b/nixos/modules/services/misc/whisparr.nix
@@ -0,0 +1,73 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.whisparr;
+in
+{
+  options = {
+    services.whisparr = {
+      enable = lib.mkEnableOption "Whisparr";
+
+      package = lib.mkPackageOption pkgs "whisparr" { };
+
+      dataDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/whisparr/.config/Whisparr";
+        description = "The directory where Whisparr stores its data files.";
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Open ports in the firewall for the Whisparr web interface.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "whisparr";
+        description = "User account under which Whisparr runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "whisparr";
+        description = "Group under which Whisparr runs.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -" ];
+
+    systemd.services.whisparr = {
+      description = "Whisparr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${lib.getExe cfg.package} -nobrowser -data='${cfg.dataDir}'";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ 6969 ]; };
+
+    users.users = lib.mkIf (cfg.user == "whisparr") {
+      whisparr = {
+        group = cfg.group;
+        home = cfg.dataDir;
+        uid = config.ids.uids.whisparr;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "whisparr") { whisparr.gid = config.ids.gids.whisparr; };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1288955272aa..a237cfb187a8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1123,6 +1123,7 @@ in {
   watchdogd = handleTest ./watchdogd.nix {};
   webhook = runTest ./webhook.nix;
   weblate = handleTest ./web-apps/weblate.nix {};
+  whisparr = handleTest ./whisparr.nix {};
   wiki-js = handleTest ./wiki-js.nix {};
   wine = handleTest ./wine.nix {};
   wireguard = handleTest ./wireguard {};
diff --git a/nixos/tests/whisparr.nix b/nixos/tests/whisparr.nix
new file mode 100644
index 000000000000..3d528a21c6e2
--- /dev/null
+++ b/nixos/tests/whisparr.nix
@@ -0,0 +1,19 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  {
+    name = "whisparr";
+    meta.maintainers = [ lib.maintainers.paveloom ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.whisparr.enable = true;
+      };
+
+    testScript = ''
+      machine.wait_for_unit("whisparr.service")
+      machine.wait_for_open_port(6969)
+      machine.succeed("curl --fail http://localhost:6969/")
+    '';
+  }
+)
