From: "Jordan Doyle" <jordan@doyle.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bin-paste: init at 2.0.0
Date: Wed, 23 Mar 2022 19:19:32 +0000
Message-ID: <165488.patch.97cd0ec4a8d2@nixpkgs.nixlore.dev>
In-Reply-To: <165488@nixpkgs.nixlore.dev>
References: <165488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165488/commits/97cd0ec4a8d243c420b670b8140d3ec976b8749e
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/web-apps/bin-paste.nix | 70 +++++++++++++++++++
 pkgs/servers/bin-paste/default.nix            | 24 +++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 4 files changed, 99 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/bin-paste.nix
 create mode 100644 pkgs/servers/bin-paste/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 59d6cf165f18..d2528241bb7a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1087,6 +1087,7 @@
   ./services/web-apps/atlassian/confluence.nix
   ./services/web-apps/atlassian/crowd.nix
   ./services/web-apps/atlassian/jira.nix
+  ./services/web-apps/bin-paste.nix
   ./services/web-apps/bookstack.nix
   ./services/web-apps/calibre-web.nix
   ./services/web-apps/code-server.nix
diff --git a/nixos/modules/services/web-apps/bin-paste.nix b/nixos/modules/services/web-apps/bin-paste.nix
new file mode 100644
index 000000000000..de5c9becca15
--- /dev/null
+++ b/nixos/modules/services/web-apps/bin-paste.nix
@@ -0,0 +1,70 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.bin-paste;
+
+in {
+  options.services.bin-paste = {
+    enable = mkEnableOption "bin-paste";
+    bindAddress = mkOption {
+      default = "[::]:8000";
+      description = "Address and port to listen on";
+      type = types.str;
+    };
+    package = mkOption {
+      default = pkgs.bin;
+      defaultText = "pkgs.bin-paste";
+      description = "Which bin derivation to use";
+      type = types.package;
+    };
+    maxPasteSize = mkOption {
+      default = 32768;
+      description = "Max allowed size of an individual paste";
+      type = types.int;
+    };
+    bufferSize = mkOption {
+      default = 1000;
+      description = "Maximum amount of pastes to store at a time";
+      type = types.int;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.bin-paste = {
+      enable = true;
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      serviceConfig = {
+        Type = "exec";
+        ExecStart = "${cfg.package}/bin/bin --buffer-size ${toString cfg.bufferSize} --max-paste-size ${toString cfg.maxPasteSize} ${cfg.bindAddress}";
+        Restart = "on-failure";
+
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        PrivateMounts = true;
+        ProtectHome = true;
+        ProtectClock = true;
+        ProtectProc = "noaccess";
+        ProcSubset = "pid";
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        RestrictSUIDSGID = true;
+        RestrictRealtime = true;
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        RemoveIPC = true;
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+        SystemCallFilter = [ "@system-service" "~@privileged" ];
+      };
+    };
+  };
+}
diff --git a/pkgs/servers/bin-paste/default.nix b/pkgs/servers/bin-paste/default.nix
new file mode 100644
index 000000000000..52220ff1d4c4
--- /dev/null
+++ b/pkgs/servers/bin-paste/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, llvmPackages, Security }:
+rustPlatform.buildRustPackage rec {
+  pname = "bin-paste";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "w4";
+    repo = "bin";
+    rev = "v${version}";
+    sha256 = "1g67k9m4aflhf2sb2xggh896xgp9vh7n2z0w5kxql0p3xa0shsi9";
+  };
+
+  cargoSha256 = "1v2ks2vdr5knn6kri0d03rvzx1mkv5qhv7xphsxpwfyykhbc0j7h";
+
+  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
+
+  meta = with lib; {
+    description = "Paste bin";
+    homepage = "https://github.com/w4/bin";
+    license = licenses.wtfpl;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5686aeb6db2e..24e22589969c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23639,6 +23639,10 @@ with pkgs;
 
   bftpd = callPackage ../servers/ftp/bftpd {};
 
+  bin-paste = callPackage ../servers/bin-paste {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   bind = callPackage ../servers/dns/bind { };
   dnsutils = bind.dnsutils;
   dig = bind.dnsutils;
