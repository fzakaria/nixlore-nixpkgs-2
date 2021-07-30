From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] Add NordVPN Package and Module
Date: Fri, 30 Jul 2021 15:25:50 +0000
Message-ID: <132082.patch.65918d776828@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/65918d77682841f0562ec82395108879e0aaf9e0
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 78 +++++++++++++++++++
 pkgs/tools/networking/nordvpn/default.nix     | 33 ++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 113 insertions(+)
 create mode 100644 nixos/modules/services/networking/nordvpn.nix
 create mode 100644 pkgs/tools/networking/nordvpn/default.nix

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
new file mode 100644
index 000000000000..11491170ba22
--- /dev/null
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -0,0 +1,78 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.nordvpn;
+in {
+  options = {
+    services.nordvpn = {
+      enable = mkEnableOption "nordvpn";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.nordvpn;
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    boot.kernelModules = [ "tun" ];
+
+    networking.iproute2.enable = true;
+
+    users.groups.nordvpn = {};
+
+    systemd.sockets.nordvpnd = {
+      description = "NordVPN Daemon Socket";
+      partOf = [ "nordvpnd.service" ];
+      listenStreams = [ "/run/nordvpn/nordvpnd.sock" ];
+      wantedBy = [ "sockets.target" ];
+
+      socketConfig = {
+        NoDelay = "true";
+        SocketGroup = "nordvpn";
+        SocketMode = "0770";
+      };
+    };
+
+    systemd.services.nordvpnd = {
+      description = "NordVPN Daemon";
+      requires = [ "nordvpnd.socket" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      wantedBy = ["default.target"];
+
+      path = [
+        pkgs.iptables
+        pkgs.iproute2
+        pkgs.sysctl
+      ];
+
+      preStart = ''
+        cp -r ${cfg.package}/var/lib/nordvpn/* /var/lib/nordvpn/
+        cp ${pkgs.openvpn}/bin/openvpn /var/lib/nordvpn/openvpn
+      '';
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/nordvpnd";
+        NonBlocking = "true";
+        KillMode = "process";
+        Restart = "on-failure";
+        RestartSec = "5";
+        Group = "nordvpn";
+      };
+    };
+
+    systemd.tmpfiles.rules = mkAfter [
+      "d /run/nordvpn 0770 root nordvpn"
+      # Maybe there is a better way to address this?
+      "d /var/lib/nordvpn/ 0770 root nordvpn"
+    ];
+
+    nixpkgs.config.allowUnfree = true;
+
+    environment.systemPackages = [ cfg.package ];
+  };
+}
diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
new file mode 100644
index 000000000000..60c5cf53af69
--- /dev/null
+++ b/pkgs/tools/networking/nordvpn/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, fetchurl, libxml2, autoPatchelfHook, dpkg }:
+
+stdenv.mkDerivation rec {
+  name = "nordvpn";
+  version = "3.10.0-1";
+
+  src = fetchurl {
+    url = "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_${version}_amd64.deb";
+    sha256 = "BNAInjJlQsYpxfUKI13oK/P6n6gpBlvgSQoJAuZ3C2M=";
+  };
+
+  nativeBuildInputs = [ libxml2 autoPatchelfHook dpkg ];
+
+  phases = [ "unpackPhase" "installPhase" "fixupPhase" "distPhase" ];
+
+  unpackPhase = "dpkg -x $src unpacked";
+
+  installPhase = ''
+      mkdir -p $out/bin
+      cp -r unpacked/* $out/
+      cp $out/usr/bin/* $out/bin
+      cp $out/usr/sbin/* $out/bin
+  '';
+
+  meta = with lib; {
+    description = "NordVPN: Best VPN service. Online security starts with a click";
+    downloadPage = "https://nordvpn.com/download/";
+    homepage = "https://nordvpn.com/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ juliosueiras ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d8cb59cd9ab..08b4719ce900 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7749,6 +7749,8 @@ in
     stdenv = clangStdenv;
   };
 
+  nordvpn = callPackages ../tools/networking/nordvpn { };
+
   oq = callPackage ../development/tools/oq { };
 
   out-of-tree = callPackage ../development/tools/out-of-tree { };
