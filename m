From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mmsd-tng: init
Date: Sun, 06 Mar 2022 22:05:26 +0000
Message-ID: <163071.patch.e8b5f1453f6b@nixpkgs.nixlore.dev>
In-Reply-To: <163071@nixpkgs.nixlore.dev>
References: <163071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163071/commits/e8b5f1453f6be443dea59644bd704c6b02eba4c2
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |  8 ++++
 .../manual/release-notes/rl-2205.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/mmsd-tng.nix  | 38 +++++++++++++++++++
 4 files changed, 49 insertions(+)
 create mode 100644 nixos/modules/services/networking/mmsd-tng.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 4f4a5a3394e6..31555b2dc916 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -134,6 +134,14 @@
           <link xlink:href="options.html#opt-services.ergochat.enable">services.ergochat</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://gitlab.com/kop316/mmsd">mmsd-tng</link>,
+          a service for sending and receiving MMS through the
+          ModemManager or ofono stack. Available as
+          <link xlink:href="options.html#opt-services.mmsd-tng.enable">services.mmsd-tng</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://github.com/ngoduykhanh/PowerDNS-Admin">PowerDNS-Admin</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index c4281561f165..9626e0501247 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -41,6 +41,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [ergochat](https://ergo.chat), a modern IRC with IRCv3 features. Available as [services.ergochat](options.html#opt-services.ergochat.enable).
 
+- [mmsd-tng](https://gitlab.com/kop316/mmsd), a service for sending and receiving MMS through the ModemManager or ofono stack. Available as [services.mmsd-tng](options.html#opt-services.mmsd-tng.enable).
+
 - [PowerDNS-Admin](https://github.com/ngoduykhanh/PowerDNS-Admin), a web interface for the PowerDNS server. Available at [services.powerdns-admin](options.html#opt-services.powerdns-admin.enable).
 
 - [pgadmin4](https://github.com/postgres/pgadmin4), an admin interface for the PostgreSQL database. Available at [services.pgadmin](options.html#opt-services.pgadmin.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f3570c3f1230..324054e80941 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -803,6 +803,7 @@
   ./services/networking/mjpg-streamer.nix
   ./services/networking/minidlna.nix
   ./services/networking/miniupnpd.nix
+  ./services/networking/mmsd-tng.nix
   ./services/networking/mosquitto.nix
   ./services/networking/monero.nix
   ./services/networking/morty.nix
diff --git a/nixos/modules/services/networking/mmsd-tng.nix b/nixos/modules/services/networking/mmsd-tng.nix
new file mode 100644
index 000000000000..441c1e7d07de
--- /dev/null
+++ b/nixos/modules/services/networking/mmsd-tng.nix
@@ -0,0 +1,38 @@
+{ pkgs, config, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.mmsd-tng;
+
+  dbusServiceFile = pkgs.writeTextFile rec {
+    name = "org.ofono.mms.service";
+    destination = "/share/dbus-1/services/${name}";
+    text = ''
+      [D-BUS Service]
+      Name=org.ofono.mms
+      Exec=${pkgs.mmsd-tng}/bin/mmsdtng
+      SystemdService=mmsd-tng.service
+    '';
+  };
+in
+{
+  options = {
+    services.mmsd-tng = {
+      enable = mkEnableOption "Multimedia Messaging Service Daemon - The Next Generation (mmsd-tng)";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.user.services.mmsd-tng = {
+      description = "Multimedia Messaging Service Daemon - The Next Generation";
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "org.ofono.mms";
+        ExecStart = "${pkgs.mmsd-tng}/bin/mmsdtng";
+      };
+    };
+
+    services.dbus.packages = [ dbusServiceFile ];
+  };
+}
