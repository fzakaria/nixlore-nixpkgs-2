From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/whoogle-search: add whoogle-search module
Date: Mon, 04 Apr 2022 22:44:52 +0000
Message-ID: <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
In-Reply-To: <167249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249/commits/6faf0f3b65980c5e72a8183a4603bb74b049d2a4
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  2 +-
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/whoogle-search.nix    | 92 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/whoogle-search.nix                | 20 ++++
 5 files changed, 115 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/networking/whoogle-search.nix
 create mode 100644 nixos/tests/whoogle-search.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 4c505f34389c..2e437ed25e33 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -6,7 +6,7 @@
 
 ## New Services {#sec-release-23.11-new-services}
 
-- Create the first release note entry in this section!
+- [whoogle-search](https://github.com/benbusby/whoogle-search), a self-hosted, ad-free, privacy-respecting metasearch engine. Available as [services.whoogle-search](options.html#opt-services.whoogle-search.enable).
 
 - [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely. Available as [services.acme-dns](#opt-services.acme-dns.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7eb8b9b71e91..7c28e158185a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1068,6 +1068,7 @@
   ./services/networking/webhook.nix
   ./services/networking/wg-quick.nix
   ./services/networking/wgautomesh.nix
+  ./services/networking/whoogle-search.nix
   ./services/networking/wireguard.nix
   ./services/networking/wpa_supplicant.nix
   ./services/networking/wstunnel.nix
diff --git a/nixos/modules/services/networking/whoogle-search.nix b/nixos/modules/services/networking/whoogle-search.nix
new file mode 100644
index 000000000000..fc3699239c10
--- /dev/null
+++ b/nixos/modules/services/networking/whoogle-search.nix
@@ -0,0 +1,92 @@
+{ config, lib, pkgs, ... }:
+
+
+let
+  cfg = config.services.whoogle-search;
+  stateDir = "/var/lib/whoogle-search";
+in
+{
+  options = with lib; {
+    services.whoogle-search = {
+      enable = mkEnableOption (mdDoc "whoogle-search service");
+
+      port = mkOption {
+        type = types.port;
+        default = 5000;
+        description = mdDoc "Port to listen on.";
+      };
+
+      listenAddress = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = mdDoc "Address to listen on for the web interface.";
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = stateDir;
+        description = mdDoc ''
+          The directory where whoogle-search will create session files.
+
+          If left as the default value this directory will automatically be
+          created before whoogle-search starts, otherwise the sysadmin is
+          responsible for ensuring the directory exists with appropriate
+          ownership and permissions.
+        '';
+      };
+
+      httpsOnly = mkOption {
+        type = types.bool;
+        default = false;
+        description = mdDoc "Enforce HTTPS redirects for all requests.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    systemd.services.whoogle-search = {
+      description = "Whoogle Search";
+      wantedBy = [ "multi-user.target" ];
+      path = [ pkgs.whoogle-search ];
+
+      preStart = ''
+        if [ ! -d '${cfg.dataDir}/static' ]; then
+          cp -r '${pkgs.whoogle-search}/${pkgs.python3.sitePackages}/app/static_runtime' '${cfg.dataDir}/static'
+        fi
+
+        # The build directory must be writable to store the session static files
+        chmod 0755 '${cfg.dataDir}/static/build'
+      '';
+
+      environment = {
+        CONFIG_VOLUME = cfg.dataDir;
+      };
+
+      serviceConfig = lib.mkMerge [
+        {
+          Type = "simple";
+          DynamicUser = true;
+          ExecStart = "${pkgs.whoogle-search}/bin/whoogle-search"
+            + " --host '${cfg.listenAddress}'"
+            + " --port '${builtins.toString cfg.port}'"
+            + lib.optionalString (cfg.httpsOnly) " --https-only";
+          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+          PrivateTmp = true;
+          ProtectSystem = true;
+          ProtectHome = true;
+          Restart = "on-failure";
+          RestartSec = "5s";
+
+          ReadWritePaths = [ cfg.dataDir ];
+        }
+        (lib.mkIf (cfg.dataDir == stateDir) {
+          StateDirectory = "whoogle-search";
+          StateDirectoryMode = "0750";
+        })
+      ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ seberm ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5e846fc83d1a..f8d439ab4119 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -821,6 +821,7 @@ in {
   warzone2100 = handleTest ./warzone2100.nix {};
   wasabibackend = handleTest ./wasabibackend.nix {};
   webhook = runTest ./webhook.nix;
+  whoogle-search = handleTest ./whoogle-search.nix {};
   wiki-js = handleTest ./wiki-js.nix {};
   wine = handleTest ./wine.nix {};
   wireguard = handleTest ./wireguard {};
diff --git a/nixos/tests/whoogle-search.nix b/nixos/tests/whoogle-search.nix
new file mode 100644
index 000000000000..3a0fa6f104ea
--- /dev/null
+++ b/nixos/tests/whoogle-search.nix
@@ -0,0 +1,20 @@
+import ./make-test-python.nix ({ pkgs, lib, ...} : {
+  name = "whoogle-search";
+  meta.maintainers = with lib.maintainers; [ seberm ];
+
+  nodes.machine = { pkgs, ... }: {
+    services.whoogle-search = {
+      enable = true;
+      port = 5000;
+      listenAddress = "127.0.0.1";
+      httpsOnly = false;
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("whoogle-search.service")
+    machine.wait_for_open_port(5000)
+    machine.wait_until_succeeds("curl --fail --show-error --silent --location localhost:5000/")
+  '';
+})
