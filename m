From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/godns: init
Date: Sun, 03 Apr 2022 18:32:17 +0000
Message-ID: <167060.patch.9eacbef56d79@nixpkgs.nixlore.dev>
In-Reply-To: <167060@nixpkgs.nixlore.dev>
References: <167060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167060/commits/9eacbef56d79123650eedee269974acd090ea455
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix         |   1 +
 nixos/modules/services/misc/godns.nix | 182 ++++++++++++++++++++++++++
 nixos/tests/all-tests.nix             |   1 +
 nixos/tests/godns.nix                 |  16 +++
 4 files changed, 200 insertions(+)
 create mode 100644 nixos/modules/services/misc/godns.nix
 create mode 100644 nixos/tests/godns.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d6c65251c628..050b3deb78a5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -554,6 +554,7 @@
   ./services/misc/gitlab.nix
   ./services/misc/gitolite.nix
   ./services/misc/gitweb.nix
+  ./services/misc/godns.nix
   ./services/misc/gogs.nix
   ./services/misc/gollum.nix
   ./services/misc/gpsd.nix
diff --git a/nixos/modules/services/misc/godns.nix b/nixos/modules/services/misc/godns.nix
new file mode 100644
index 000000000000..17b6562b3726
--- /dev/null
+++ b/nixos/modules/services/misc/godns.nix
@@ -0,0 +1,182 @@
+{ pkgs, lib, config, options, ... }:
+
+with lib;
+
+let
+  cfg = config.services.godns;
+
+  cfgFile = pkgs.writeText "godns.json" (builtins.toJSON (
+    (filterAttrsRecursive (n: v: v != null && v != []) ({
+      provider = cfg.provider;
+      email = cfg.email;
+      password = cfg.password;
+      password_file = cfg.passwordFile;
+      login_token = cfg.loginToken;
+      login_token_file = cfg.loginTokenFile;
+      domains = (map
+        (elem: {
+          domain_name = elem.domainName;
+          sub_domains = elem.subDomains;
+        })
+        cfg.domains);
+      ip_url = cfg.ipv4Url;
+      ipv6_url = cfg.ipv6Url;
+      ip_type = cfg.ipType;
+      interval = cfg.interval;
+      resolver = cfg.resolver;
+    } // cfg.extraConf)
+  )));
+
+in
+{
+  options = {
+    services.godns = {
+      enable = mkEnableOption "GoDNS";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.godns;
+        defaultText = literalExpression "pkgs.godns";
+        description = "GoDNS package to use";
+      };
+
+      provider = mkOption {
+        type = types.enum [ "Cloudflare" "DNSPod" "Dreamhost" "Dynv6" "Google" "AliDNS" "DuckDNS" "NoIP" "HE" "Scaleway" "Linode" ];
+        default = "Cloudflare";
+        description = "One of the supported DNS providers.";
+      };
+
+      email = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Email of the DNS provider.";
+      };
+
+      password = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Password of the DNS provider.";
+      };
+
+      passwordFile = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Path to file containing password of the DNS provider.";
+      };
+
+      loginToken = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "API token of the DNS provider.";
+      };
+
+      loginTokenFile = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Path to file containing API token of the DNS provider.";
+      };
+
+      domains = mkOption {
+        type = with types; listOf (submodule { options = {
+          domainName = mkOption {
+            type = str;
+            description = "Name of the domain to update.";
+          };
+          subDomains = mkOption {
+            type = listOf str;
+            description = "List of subdomains to update.";
+          };
+        }; });
+        default = [];
+        description = "Domains list, with your sub domains.";
+      };
+
+      ipv4Url = mkOption {
+        type = types.str;
+        default = "https://ip4.seeip.org";
+        description = "A URL for fetching one's public IPv4 address.";
+      };
+
+      ipv6Url = mkOption {
+        type = types.str;
+        default = "https://ip6.seeip.org";
+        description = "A URL for fetching one's public IPv6 address.";
+      };
+
+      ipType = mkOption {
+        type = types.enum [ "IPv4" "IPv6" ];
+        default = "IPv4";
+        description = "Switch deciding if IPv4 or IPv6 should be used.";
+      };
+
+      interval = mkOption {
+        type = types.int;
+        default = 300;
+        description = "How often (in seconds) the public IP should be updated.";
+      };
+
+      resolver = mkOption {
+        type = types.str;
+        default = "8.8.8.8";
+        description = "Address of a public DNS server to use.";
+      };
+
+      extraConf = mkOption {
+        type = types.attrs;
+        default = {};
+        description = "GoDNS extra configuration";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "godns";
+        description = "User under which godns runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "godns";
+        description = "Group under which godns runs.";
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/godns";
+        description = "GoDNS data directory.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
+    ];
+
+    systemd.services.godns = {
+      description = "GoDNS";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = mkForce {
+        WorkingDirectory = cfg.dataDir;
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.package}/bin/godns -c ${cfgFile}";
+        Restart = "on-failure";
+      };
+    };
+
+    users.users = mkIf (cfg.user == "godns") {
+      godns = {
+        description = "GoDNS service user";
+        group = cfg.group;
+        home = cfg.dataDir;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "godns") {
+      godns = {};
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dcbdf34e9441..89ffa8a148f8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -182,6 +182,7 @@ in
   gobgpd = handleTest ./gobgpd.nix {};
   gocd-agent = handleTest ./gocd-agent.nix {};
   gocd-server = handleTest ./gocd-server.nix {};
+  godns = handleTest ./godns.nix {};
   google-oslogin = handleTest ./google-oslogin {};
   gotify-server = handleTest ./gotify-server.nix {};
   grafana = handleTest ./grafana.nix {};
diff --git a/nixos/tests/godns.nix b/nixos/tests/godns.nix
new file mode 100644
index 000000000000..bd8160b90d4e
--- /dev/null
+++ b/nixos/tests/godns.nix
@@ -0,0 +1,16 @@
+import ./make-test-python.nix ({ lib, ... }:
+
+with lib;
+
+{
+  name = "godns";
+  meta.maintainers = with maintainers; [ tboerger ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    { services.godns.enable = true; };
+
+  testScript = ''
+    machine.wait_for_unit("godns.service")
+  '';
+})
