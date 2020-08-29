From: "Alexandre Macabies" <web+oss@zopieux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/improut: new module
Date: Sat, 29 Aug 2020 19:25:29 +0000
Message-ID: <96632.patch.2959a1365656@nixpkgs.nixlore.dev>
In-Reply-To: <96632@nixpkgs.nixlore.dev>
References: <96632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96632/commits/2959a1365656e0faf62fa7a28bf23c59f3cb354e
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/web-apps/improut.nix | 119 ++++++++++++++++++++
 nixos/tests/all-tests.nix                   |   1 +
 nixos/tests/improut.nix                     |  22 ++++
 4 files changed, 143 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/improut.nix
 create mode 100644 nixos/tests/improut.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c837976286b4..398ed35e3532 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -853,6 +853,7 @@
   ./services/web-apps/icingaweb2/icingaweb2.nix
   ./services/web-apps/icingaweb2/module-monitoring.nix
   ./services/web-apps/ihatemoney
+  ./services/web-apps/improut.nix
   ./services/web-apps/jirafeau.nix
   ./services/web-apps/jitsi-meet.nix
   ./services/web-apps/limesurvey.nix
diff --git a/nixos/modules/services/web-apps/improut.nix b/nixos/modules/services/web-apps/improut.nix
new file mode 100644
index 000000000000..a1cdda5ccf4b
--- /dev/null
+++ b/nixos/modules/services/web-apps/improut.nix
@@ -0,0 +1,119 @@
+{ config, pkgs, lib, ... }:
+
+let
+  cfg = config.services.improut;
+  defaultGroup = "improut";
+
+in {
+  options.services.improut = {
+    enable = lib.mkEnableOption "improut image hosting";
+
+    storageDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/improut";
+      example = "/var/lib/improut";
+      description = ''
+        Directory to store uploaded images.
+      '';
+    };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "localhost";
+      example = "localhost";
+      description = ''
+        Hostname to listen on.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8985;
+      example = 8985;
+      description = ''
+        Port to listen on.
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "improut";
+      example = "improut";
+      description = ''
+        Group owning the uploaded files.
+      '';
+    };
+
+    maxSize = lib.mkOption {
+      type = lib.types.int;
+      default = 10485760;  # 10 MiB
+      example = 10485760;
+      description = ''
+        Maximum upload body size to accept, in bytes. Actual maximum file size will be a few bytes smaller.
+      '';
+    };
+
+    maxLifetime = lib.mkOption {
+      type = lib.types.nullOr lib.types.int;
+      default = null;
+      example = 30;
+      description = ''
+        Maximum lifetime in days this improut server supports. <literal>0</literal> for unlimited.
+      '';
+    };
+
+    defaultLifetime = lib.mkOption {
+      type = lib.types.nullOr lib.types.int;
+      default = null;
+      example = 7;
+      description = ''
+        Default lifetime in days. Users can set a different value as long as it's below <literal>maxLifetime</literal>.
+        <literal>0</literal> for unlimited default lifetime.
+      '';
+    };
+
+    expireCheckInterval = lib.mkOption {
+      type = lib.types.nullOr lib.types.int;
+      default = null;
+      example = 24;
+      description = ''
+        Interval in hours to scan for and delete expired images.
+      '';
+    };
+
+    xAccel = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "/storage";
+      description = ''
+        If non-null, enables X-Accel-Redirect mechanism with this prefix instead of serving images from improut.
+        This will set the header <literal>X-Accel-Redirect: {xAccel}/{image-name}</literal>
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.groups."${cfg.group}" = {};
+    systemd.tmpfiles.rules = [ "d '${cfg.storageDir}' 0770 root ${cfg.group} -" ];
+    systemd.services.improut = {
+      description = "improut image hosting server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        SupplementaryGroups = cfg.group;
+        Restart = "on-failure";
+        ExecStart = ''
+          ${pkgs.improut}/bin/improut \
+            -listen ${cfg.listenAddress}:${toString cfg.port} \
+            -root ${cfg.storageDir} \
+            -max-size ${toString cfg.maxSize} \
+            ${lib.optionalString (cfg.maxLifetime != null) "-max-lifetime ${toString cfg.maxLifetime}"} \
+            ${lib.optionalString (cfg.defaultLifetime != null) "-default-lifetime ${toString cfg.defaultLifetime}"} \
+            ${lib.optionalString (cfg.expireCheckInterval != null) "-expire-interval ${toString cfg.expireCheckInterval}"} \
+            ${lib.optionalString (cfg.xAccel != null) "-xaccel ${cfg.xAccel}"}
+        '';
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fabd525dd90a..5c5d846eb99a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -152,6 +152,7 @@ in
   icingaweb2 = handleTest ./icingaweb2.nix {};
   iftop = handleTest ./iftop.nix {};
   ihatemoney = handleTest ./ihatemoney.nix {};
+  improut = handleTest ./improut.nix {};
   incron = handleTest ./incron.nix {};
   influxdb = handleTest ./influxdb.nix {};
   initrd-network-ssh = handleTest ./initrd-network-ssh {};
diff --git a/nixos/tests/improut.nix b/nixos/tests/improut.nix
new file mode 100644
index 000000000000..cdbb68635a51
--- /dev/null
+++ b/nixos/tests/improut.nix
@@ -0,0 +1,22 @@
+import ./make-test-python.nix ({ lib, ... }: {
+  name = "improut";
+  meta.maintainers = with lib.maintainers; [ zopieux ];
+
+  machine = { pkgs, lib, ... }: {
+    services.improut = {
+      enable = true;
+      maxSize = 1234;
+      defaultLifetime = 42;
+      maxLifetime = 1337;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("improut.service")
+    machine.wait_for_open_port(8985)
+
+    machine.succeed("curl -sSf localhost:8985/infos | grep -q 'max_file_size\":1234'")
+    machine.succeed("curl -sSf localhost:8985/infos | grep -q 'max_delay\":1337'")
+    machine.succeed("curl -sSf localhost:8985/infos | grep -q 'default_delay\":42'")
+  '';
+})
