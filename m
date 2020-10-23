From: "wedens" <kirill.wedens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radeon-profile-daemon: init at 20190603
Date: Fri, 23 Oct 2020 09:47:06 +0000
Message-ID: <101450.patch.4f7ea26b28ab@nixpkgs.nixlore.dev>
In-Reply-To: <101450@nixpkgs.nixlore.dev>
References: <101450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101450/commits/4f7ea26b28ab253d53bae210145de5c49e3c92b6
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/hardware/radeon-profile.nix      | 32 +++++++++++++++++++
 .../misc/radeon-profile-daemon/default.nix    | 30 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 65 insertions(+)
 create mode 100644 nixos/modules/services/hardware/radeon-profile.nix
 create mode 100644 pkgs/tools/misc/radeon-profile-daemon/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 214d9356aa6a..9f84369269b1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -363,6 +363,7 @@
   ./services/hardware/pcscd.nix
   ./services/hardware/pommed.nix
   ./services/hardware/ratbagd.nix
+  ./services/hardware/radeon-profile.nix
   ./services/hardware/sane.nix
   ./services/hardware/sane_extra_backends/brscan4.nix
   ./services/hardware/sane_extra_backends/dsseries.nix
diff --git a/nixos/modules/services/hardware/radeon-profile.nix b/nixos/modules/services/hardware/radeon-profile.nix
new file mode 100644
index 000000000000..c730eccb78ad
--- /dev/null
+++ b/nixos/modules/services/hardware/radeon-profile.nix
@@ -0,0 +1,32 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.hardware.radeon-profile;
+in
+{
+  options.services.hardware.radeon-profile = {
+    enable = mkEnableOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        radeon-profile daemon
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.radeon-profile ];
+
+    systemd.services.radeon-profile = {
+      description = "radeon-profile daemon";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.radeon-profile-daemon}/bin/radeon-profile-daemon";
+        PrivateTmp = "yes";
+        PrivateDevices = "yes";
+      };
+    };
+  };
+}
diff --git a/pkgs/tools/misc/radeon-profile-daemon/default.nix b/pkgs/tools/misc/radeon-profile-daemon/default.nix
new file mode 100644
index 000000000000..0ea348e0796f
--- /dev/null
+++ b/pkgs/tools/misc/radeon-profile-daemon/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub
+, qtbase, qtcharts, qmake, libXrandr, libdrm
+}:
+
+stdenv.mkDerivation rec {
+  pname = "radeon-profile-daemon";
+  version = "20190603";
+
+  nativeBuildInputs = [ qmake ];
+  buildInputs = [ qtbase qtcharts libXrandr libdrm ];
+
+  src = (fetchFromGitHub {
+    owner  = "marazmista";
+    repo   = "radeon-profile-daemon";
+    rev    = version;
+    sha256 = "06qxq2hv3l9shna8x5d9awbdm9pbwlc6vckcr63kf37rrs8ykk0j";
+  }) + "/radeon-profile-daemon";
+
+  preConfigure = ''
+    substituteInPlace radeon-profile-daemon.pro \
+      --replace "/usr/" "$out/"
+  '';
+
+  meta = with lib; {
+    description = "Application to read current clocks of AMD Radeon cards";
+    homepage    = "https://github.com/marazmista/radeon-profile";
+    license     = licenses.gpl2Plus;
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ea78c5d1045..44337e2f6822 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6791,6 +6791,8 @@ in
 
   radeon-profile = libsForQt5.callPackage ../tools/misc/radeon-profile { };
 
+  radeon-profile-daemon = libsForQt5.callPackage ../tools/misc/radeon-profile-daemon { };
+
   radsecproxy = callPackage ../tools/networking/radsecproxy { };
 
   radvd = callPackage ../tools/networking/radvd { };
