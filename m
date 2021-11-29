From: "Rasmus Thomsen" <oss@cogitri.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/asusd: init
Date: Mon, 29 Nov 2021 00:26:54 +0000
Message-ID: <147786.patch.af905ed85278@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786/commits/af905ed852787a94bc27cf0fd66b6e5e3dc5ba18
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |  8 ++++
 .../manual/release-notes/rl-2211.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/asusd.nix         | 48 +++++++++++++++++++
 4 files changed, 59 insertions(+)
 create mode 100644 nixos/modules/services/misc/asusd.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index a11c2bb61ffb..6444a4d133a8 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -119,6 +119,14 @@
           <link xlink:href="options.html#opt-virtualisation.appvm.enable">virtualisation.appvm</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://asus-linux.org/asusctl">asusd</link>,
+          an utility for controlling the lighting, fan curve, GPU mode
+          and more on supported Asus laptops. Available at
+          [services.asusd].
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://dragonflydb.io/">dragonflydb</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 275c522a54f1..606afbd0075b 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -54,6 +54,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [appvm](https://github.com/jollheef/appvm), Nix based app VMs. Available as [virtualisation.appvm](options.html#opt-virtualisation.appvm.enable).
 
+- [asusd](https://asus-linux.org/asusctl), an utility for controlling the lighting, fan curve, GPU mode and more on supported Asus laptops. Available at [services.asusd].
+
 - [dragonflydb](https://dragonflydb.io/), a modern replacement for Redis and Memcached. Available as [services.dragonflydb](#opt-services.dragonflydb.enable).
 
 - [infnoise](https://github.com/leetronics/infnoise), a hardware True Random Number Generator dongle.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3b54c4c9eb53..1cd948f596b4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -533,6 +533,7 @@
   ./services/misc/airsonic.nix
   ./services/misc/ankisyncd.nix
   ./services/misc/apache-kafka.nix
+  ./services/misc/asusd.nix
   ./services/misc/autofs.nix
   ./services/misc/autorandr.nix
   ./services/misc/bazarr.nix
diff --git a/nixos/modules/services/misc/asusd.nix b/nixos/modules/services/misc/asusd.nix
new file mode 100644
index 000000000000..a6a79dc8af3b
--- /dev/null
+++ b/nixos/modules/services/misc/asusd.nix
@@ -0,0 +1,48 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  ###### interface
+
+  options = {
+    services.asusd = {
+      enable = mkOption {
+        description = ''
+          Use asusd to control the lighting, fan curve, GPU mode and more
+          on supported Asus laptops.
+        '';
+        type = types.bool;
+        default = false;
+      };
+      enable-power-profiles-daemon = mkOption {
+        description = ''
+          Enable integration with power-profiles-daemon, which is necessary
+          for asusctl's 'profile' subcommand.
+        '';
+        type = types.bool;
+        default = true;
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf config.services.asusd.enable (mkMerge [
+    {
+      services.supergfxd.enable = true;
+      services.power-profiles-daemon.enable = true;
+      environment.systemPackages = with pkgs; [ asusctl ];
+      services.dbus.packages = with pkgs; [ asusctl ];
+      services.udev.packages = with pkgs; [ asusctl ];
+      systemd.packages = with pkgs; [ asusctl ];
+    }
+    (mkIf config.services.asusd.enable-power-profiles-daemon {
+      services.power-profiles-daemon.enable = true;
+      systemd.services.power-profiles-daemon = {
+        enable = true;
+        wantedBy = [ "multi-user.target" ];
+      };
+    })
+  ]);
+}
