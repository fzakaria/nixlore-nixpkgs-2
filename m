From: "Michel Weitbrecht" <slothofanarchy1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Wed, 09 Dec 2020 14:38:48 +0000
Message-ID: <106453.patch.c2755e5a7022@nixpkgs.nixlore.dev>
In-Reply-To: <106453@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453/commits/c2755e5a70227845f7fdf6c7f4173031312e17ac
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../security/clamav-unofficial-sigs.nix       | 87 +++++++++++++++++++
 .../tools/security/clamav-unofficial-sigs.nix | 47 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 137 insertions(+)
 create mode 100644 nixos/modules/services/security/clamav-unofficial-sigs.nix
 create mode 100644 pkgs/tools/security/clamav-unofficial-sigs.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 33d2bc3decc6..0b6f6b69f714 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -808,6 +808,7 @@
   ./services/security/certmgr.nix
   ./services/security/cfssl.nix
   ./services/security/clamav.nix
+  ./services/security/clamav-unofficial-sigs.nix
   ./services/security/fail2ban.nix
   ./services/security/fprintd.nix
   ./services/security/fprot.nix
diff --git a/nixos/modules/services/security/clamav-unofficial-sigs.nix b/nixos/modules/services/security/clamav-unofficial-sigs.nix
new file mode 100644
index 000000000000..7c1cf4610fb6
--- /dev/null
+++ b/nixos/modules/services/security/clamav-unofficial-sigs.nix
@@ -0,0 +1,87 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.clamav-unofficial-sigs;
+in {
+  options.services.clamav-unofficial-sigs = with types; {
+    enable = mkEnableOption "Unofficial ClamAV signatures";
+
+    user = mkOption {
+      type = str;
+      description = "User to run systemd service under";
+      default = "clamav";
+    };
+
+    group = mkOption {
+      type = str;
+      description = "Group to run systemd service under. Should be the same as used by clamav in order to allow this service access to the clamav database.";
+      default = "clamav";
+    };
+
+    extraConfig = mkOption {
+      type = attrsOf str;
+      description = "Extra key-value pairs to configure in user.conf";
+      example = { malwarepatrol_receipt_code = "YOUR-RECEIPT-NUMBER"; };
+      default = {};
+    };
+
+    extraConfigFiles = mkOption {
+      type = listOf str;
+      description = "Extra configuration files to include";
+      default = [];
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.tmpfiles.rules = [
+      "d /var/lib/secrets/clamav-unofficial-sigs 0700 ${cfg.user} ${cfg.group} -"
+    ];
+
+    systemd.services.clamav-unofficial-sigs = {
+      startAt = "hourly";
+      description = "Update unofficial ClamAV signatures";
+
+      serviceConfig = {
+        ExecStart = "${pkgs.clamav-unofficial-sigs}/bin/clamav-unofficial-sigs.sh";
+        User = "${cfg.user}";
+        Group = "${cfg.group}";
+        StateDirectory = "clamav-unofficial-sigs";
+        ReadWritePaths = [ "/var/lib/clamav/" ];
+
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        RestrictSUIDSGID = true;
+        PrivateMounts = true;
+
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+
+        ProtectKernelModules = true;
+        SystemCallArchitectures = "native";
+        ProtectKernelLogs = true;
+        ProtectClock = true;
+
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
+
+        LockPersonality = true;
+        ProtectHostname = true;
+        RestrictRealtime = true;
+        MemoryDenyWriteExecute = true;
+        RestrictNamespaces = true;
+        RemoveIPC = true;
+        UMask = "0077";
+      };
+    };
+
+    environment.etc."clamav-unofficial-sigs/master.conf".source = "${pkgs.clamav-unofficial-sigs}/etc/clamav-unofficial-sigs/master.conf";
+    environment.etc."clamav-unofficial-sigs/os.conf".source = "${pkgs.clamav-unofficial-sigs}/etc/clamav-unofficial-sigs/os.conf";
+    environment.etc."clamav-unofficial-sigs/user.conf".text = ''
+      ${concatStringsSep "\n" (mapAttrsToList (k: v: ''${k}="${v}"'') cfg.extraConfig)}
+      ${concatStringsSep "\n" (map (path: "source '${path}'") cfg.extraConfigFiles)}
+    '';
+  };
+}
diff --git a/pkgs/tools/security/clamav-unofficial-sigs.nix b/pkgs/tools/security/clamav-unofficial-sigs.nix
new file mode 100644
index 000000000000..d373efdb8403
--- /dev/null
+++ b/pkgs/tools/security/clamav-unofficial-sigs.nix
@@ -0,0 +1,47 @@
+{ stdenv, lib, fetchFromGitHub, makeWrapper, clamav, rsync, coreutils, gnutar, curl, gzip, dnsutils, gnupg, glibc, gawk, diffutils, bind }:
+
+stdenv.mkDerivation rec {
+  pname = "clamav-unofficial-sigs";
+  version = "7.2";
+
+  src = fetchFromGitHub {
+    owner = "extremeshok";
+    repo = "clamav-unofficial-sigs";
+    rev = "${version}";
+    sha256 = "sha256-KZh8f4BB31b4ZBOrp4z/+TCqsppa2cyfteM3OUVv57A=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/etc/clamav-unofficial-sigs
+    mkdir -p $out/bin
+
+    cp clamav-unofficial-sigs.sh $out/bin
+    chmod +x $out/bin/clamav-unofficial-sigs.sh
+
+    cp config/master.conf $out/etc/clamav-unofficial-sigs
+
+    echo '
+    allow_upgrades="no"
+    allow_update_checks="no"
+    clam_user="clamav"
+    clam_group="clamav"
+    clamd_pid="/run/clamav/clamd.pid"
+    clamd_socket="/run/clamav/clamd.ctl"
+    log_pipe_cmd="systemd-cat -t clamav-unofficial-sigs"
+    enable_random="no"
+    user_configuration_complete="yes"
+    ' > $out/etc/clamav-unofficial-sigs/os.conf
+
+    wrapProgram $out/bin/clamav-unofficial-sigs.sh --prefix PATH : "${lib.makeBinPath [ clamav coreutils gzip rsync gnutar curl dnsutils bind.host gnupg glibc gawk diffutils ]}"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/extremeshok/clamav-unofficial-sigs";
+    description = "ClamAV Unofficial Signatures Updater";
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ SlothOfAnarchy ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99d7fadeb854..63bf4f905483 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3120,6 +3120,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
 
+  clamav-unofficial-sigs = callPackage ../tools/security/clamav-unofficial-sigs.nix {};
+
   clex = callPackage ../tools/misc/clex { };
 
   client-ip-echo = callPackage ../servers/misc/client-ip-echo { };
