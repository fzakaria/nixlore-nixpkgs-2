From: "Luis Chavarriaga" <luischa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nordvpn: init at 3.15.5
Date: Sat, 11 Mar 2023 06:50:19 +0000
Message-ID: <220616.patch.b5127ae18b29@nixpkgs.nixlore.dev>
In-Reply-To: <220616@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616/commits/b5127ae18b296fd6c3cbbc0f881b82ff373ddabf
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/nordvpn.nix | 50 +++++++++++
 .../networking/nordvpn/default.nix            | 82 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 141 insertions(+)
 create mode 100644 nixos/modules/services/networking/nordvpn.nix
 create mode 100644 pkgs/applications/networking/nordvpn/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 22f42cf5f382..d106c4fcd2be 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9196,6 +9196,12 @@
     githubId = 22085373;
     name = "Luis Hebendanz";
   };
+  LuisChDev = {
+    name = "Luis Chavarriaga";
+    email = "luischa123@gmail.com";
+    github = "LuisChDev";
+    githubId = 24978009;
+  };
   luispedro = {
     email = "luis@luispedro.org";
     github = "luispedro";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0899e702babf..71e2fc387fef 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -845,6 +845,7 @@
   ./services/networking/ergochat.nix
   ./services/networking/eternal-terminal.nix
   ./services/networking/expressvpn.nix
+  ./services/networking/nordvpn.nix
   ./services/networking/fakeroute.nix
   ./services/networking/ferm.nix
   ./services/networking/firefox-syncserver.nix
diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
new file mode 100644
index 000000000000..67062086be94
--- /dev/null
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -0,0 +1,50 @@
+{ config, lib, pkgs, ... }:
+
+with lib; {
+  options.services.nordvpn.enable = mkOption {
+    type = types.bool;
+    default = false;
+    description = mdDoc ''
+      Whether to enable the NordVPN daemon. Note that you'll have to set
+      `networking.firewall.checkReversePath = false;`, add UDP 1194
+      and TCP 443 to the list of allowed ports in the firewall and add your
+      user to the "nordvpn" group (`users.users.<username>.extraGroups`).
+    '';
+  };
+
+  config = mkIf config.services.nordvpn.enable {
+    environment.systemPackages = [ pkgs.nordvpn ];
+
+    users.groups.nordvpn = {};
+    systemd = {
+      services.nordvpn = {
+        description = "NordVPN daemon.";
+        serviceConfig = {
+          ExecStart = "${pkgs.nordvpn}/bin/nordvpnd";
+          NonBlocking = true;
+          KillMode = "process";
+          Restart = "on-failure";
+          RestartSec = 5;
+          RuntimeDirectory = "nordvpn";
+          RuntimeDirectoryMode = "0750";
+          Group = "nordvpn";
+        };
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network-online.target" ];
+        wants = [ "network-online.target" ];
+      };
+
+      tmpfiles.rules = [
+        "d /run/nordvpn 0770 root nordvpn"
+      ];
+    };
+
+    system.activationScripts.nordvpn = ''
+      mkdir -p /run/nordvpn
+      mkdir -m 700 -p /var/lib/nordvpn
+      if [ -z "$(ls -A /var/lib/nordvpn)" ]; then
+        cp -r ${pkgs.nordvpn}/var/lib/nordvpn/* /var/lib/nordvpn
+      fi
+    '';
+  };
+}
diff --git a/pkgs/applications/networking/nordvpn/default.nix b/pkgs/applications/networking/nordvpn/default.nix
new file mode 100644
index 000000000000..23b455c29701
--- /dev/null
+++ b/pkgs/applications/networking/nordvpn/default.nix
@@ -0,0 +1,82 @@
+{ autoPatchelfHook, buildFHSEnv, dpkg, fetchurl, lib, stdenv, sysctl
+, iptables, iproute2, procps, cacert, libxml2, libidn2, zlib, wireguard-tools }:
+
+let
+  pname = "nordvpn";
+  version = "3.15.5";
+
+  nordVPNBase = stdenv.mkDerivation {
+    inherit pname version;
+
+    src = fetchurl {
+      url =
+        "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_${version}_amd64.deb";
+      hash = "sha256-7IvtpWiwVFaOc9/2NzG9mAGaWAeBZXNPdqCumdslawI=";
+    };
+
+    buildInputs = [ libxml2 libidn2 ];
+    nativeBuildInputs = [ dpkg autoPatchelfHook stdenv.cc.cc.lib ];
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    unpackPhase = ''
+      runHook preUnpack
+      dpkg --fsys-tarfile $src | tar --extract
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mv usr/ $out/
+      mv var/ $out/
+      mv etc/ $out/
+      runHook postInstall
+    '';
+  };
+
+  nordVPNfhs = buildFHSEnv {
+    name = "nordvpnd";
+    runScript = "nordvpnd";
+
+    # hardcoded path to /sbin/ip
+    targetPkgs = pkgs:
+      with pkgs; [
+        nordVPNBase
+        sysctl
+        iptables
+        iproute2
+        procps
+        cacert
+        libxml2
+        libidn2
+        zlib
+        wireguard-tools
+      ];
+  };
+
+in stdenv.mkDerivation {
+  inherit pname version;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/share $out/lib/systemd/system
+    ln -s ${nordVPNBase}/bin/nordvpn $out/bin
+    ln -s ${nordVPNfhs}/bin/nordvpnd $out/bin
+    ln -s ${nordVPNBase}/share/{bash-completion,doc,man} $out/share/
+    ln -s ${nordVPNBase}/var $out/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "CLI client for NordVPN";
+    homepage = "https://www.nordvpn.com";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ LuisChDev ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68647b82be5d..97565b772e6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -543,6 +543,8 @@ with pkgs;
 
   expressvpn = callPackage ../applications/networking/expressvpn { };
 
+  nordvpn = callPackage ../applications/networking/nordvpn { };
+
   figma-agent = callPackage ../applications/graphics/figma-agent { };
 
   figma-linux = callPackage ../applications/graphics/figma-linux { };
