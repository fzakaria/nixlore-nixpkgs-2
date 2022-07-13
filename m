From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oddjob: init at 0.34.7
Date: Wed, 13 Jul 2022 14:16:32 +0000
Message-ID: <181366.patch.1290ef8ea4bc@nixpkgs.nixlore.dev>
In-Reply-To: <181366@nixpkgs.nixlore.dev>
References: <181366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181366/commits/1290ef8ea4bc2bd002a9ce1b9020dcd244dd025c
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/admin/oddjobd.nix  | 36 ++++++++++++++++++++
 pkgs/os-specific/linux/oddjob/default.nix | 41 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 4 files changed, 80 insertions(+)
 create mode 100644 nixos/modules/services/admin/oddjobd.nix
 create mode 100644 pkgs/os-specific/linux/oddjob/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 82c0b5d74de3..2cec5d87ed9a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -269,6 +269,7 @@
   ./security/systemd-confinement.nix
   ./security/tpm2.nix
   ./services/admin/meshcentral.nix
+  ./services/admin/oddjobd.nix
   ./services/admin/oxidized.nix
   ./services/admin/pgadmin.nix
   ./services/admin/salt/master.nix
diff --git a/nixos/modules/services/admin/oddjobd.nix b/nixos/modules/services/admin/oddjobd.nix
new file mode 100644
index 000000000000..0998df6ef3a3
--- /dev/null
+++ b/nixos/modules/services/admin/oddjobd.nix
@@ -0,0 +1,36 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  pkg = pkgs.oddjob;
+  cfg = config.services.oddjobd;
+in
+{
+  options.services.oddjobd = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable the oddjob service which allows scheduling jobs over DBUS.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.packages = [ pkgs.oddjob ];
+
+    systemd.services.oddjobd = {
+      wantedBy = ["multi-user.target"];
+      after = ["network.target"];
+      description = "DBUS Odd-job Daemon";
+      enable = true;
+      documentation = ["man:oddjobd(8)" "man:oddjobd.conf(5)"];
+      #serviceConfig = {
+        #Type = "dbus";
+        #BusName = "org.freedesktop.oddjob";
+        #ExecStart = "${pkgs.oddjob}/bin/oddjobd";
+      #};
+    };
+  };
+}
diff --git a/pkgs/os-specific/linux/oddjob/default.nix b/pkgs/os-specific/linux/oddjob/default.nix
new file mode 100644
index 000000000000..2ee0191eb682
--- /dev/null
+++ b/pkgs/os-specific/linux/oddjob/default.nix
@@ -0,0 +1,41 @@
+{ lib, pkgs, stdenv, libxml2, dbus, pam, systemd, pkg-config, autoreconfHook }:
+stdenv.mkDerivation rec {
+
+  pname = "oddjob";
+  version = "0.34.7";
+
+  src = pkgs.fetchurl {
+     url =
+       "https://pagure.io/oddjob/archive/${pname}-${version}/oddjob-${pname}-${version}.tar.gz";
+     sha256 = "sha256-SUOsMH55HtEsk5rX0CXK0apDObTj738FGOaL5xZRnIM=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs =
+    [ libxml2 dbus pam systemd ];
+
+  postPatch = ''
+    substituteInPlace configure.ac --replace 'SYSTEMDSYSTEMUNITDIR=`pkg-config --variable=systemdsystemunitdir systemd 2> /dev/null`' "SYSTEMDSYSTEMUNITDIR=${placeholder "out"}"
+    substituteInPlace configure.ac --replace 'SYSTEMDSYSTEMUNITDIR=`pkg-config --variable=systemdsystemunitdir systemd`' "SYSTEMDSYSTEMUNITDIR=${placeholder "out"}"
+  '';
+
+  configureFlags = [
+    "--prefix=${placeholder "out"}"
+    "--sysconfdir=${placeholder "out"}/etc"
+    "--with-selinux-acls=no"
+    "--with-selinux-labels=no"
+  ];
+
+  postConfigure = ''
+    substituteInPlace src/oddjobd.c --replace "globals.selinux_enabled" "FALSE"
+  '';
+
+  meta = with lib; {
+    description = "Odd Job Daemon";
+    homepage = "https://pagure.io/oddjob";
+    changelog = "https://pagure.io/oddjob/blob/master/f/ChangeLog";
+    license = licenses.bsd0;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ s1341 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c8af61fe2f2..983d124b710b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8120,6 +8120,8 @@ with pkgs;
 
   node2nix = nodePackages.node2nix;
 
+  oddjob = callPackage ../os-specific/linux/oddjob { };
+
   openipmi = callPackage ../tools/system/openipmi { };
 
   ox = callPackage ../applications/editors/ox { };
