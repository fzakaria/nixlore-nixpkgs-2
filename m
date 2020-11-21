From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dns-over-https: init at 2.2.2
Date: Sat, 21 Nov 2020 21:51:09 +0000
Message-ID: <104530.patch.7c45821d4c56@nixpkgs.nixlore.dev>
In-Reply-To: <104530@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530/commits/7c45821d4c56f2b52fcb533e0c415469635a8daa
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/m13253/dns-over-https

This is a Go implementation of a DoH client and server.

Includes a nixos module with rudimentary customisation and tests.
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/dns-over-https.nix    | 201 ++++++++++++++++++
 nixos/tests/dns-over-https.nix                |  63 ++++++
 .../networking/dns-over-https/default.nix     |  22 ++
 pkgs/top-level/all-packages.nix               |   2 +
 5 files changed, 289 insertions(+)
 create mode 100644 nixos/modules/services/networking/dns-over-https.nix
 create mode 100644 nixos/tests/dns-over-https.nix
 create mode 100644 pkgs/tools/networking/dns-over-https/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0a38fa317305..30ab67128492 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -615,6 +615,7 @@
   ./services/networking/ddclient.nix
   ./services/networking/dhcpcd.nix
   ./services/networking/dhcpd.nix
+  ./services/networking/dns-over-https.nix
   ./services/networking/dnscache.nix
   ./services/networking/dnscrypt-proxy2.nix
   ./services/networking/dnscrypt-wrapper.nix
diff --git a/nixos/modules/services/networking/dns-over-https.nix b/nixos/modules/services/networking/dns-over-https.nix
new file mode 100644
index 000000000000..9c7428740dd3
--- /dev/null
+++ b/nixos/modules/services/networking/dns-over-https.nix
@@ -0,0 +1,201 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.dns-over-https;
+  clientBootstrap = concatMapStringsSep "," (x: "\"${x}\"") cfg.client.bootstrap;
+  clientListen = concatMapStringsSep "," (x: "\"${x}\"") cfg.client.listen;
+  clientPassthrough = concatMapStringsSep "," (x: "\"${x}\"") cfg.client.passthrough;
+  clientUpstream = concatMapStrings (s: "[[upstream.upstream_ietf]]\n  url = \"${s.url}\"\n  weight = ${toString s.weight}\n") cfg.client.upstream;
+  serverListen = concatMapStringsSep "," (x: "\"${x}\"") cfg.server.listen;
+  serverUpstream = concatMapStringsSep "," (x: "\"${x}\"") cfg.server.upstream;
+
+  # See upstream: https://github.com/m13253/dns-over-https/blob/master/doh-client/doh-client.conf
+  clientConf = pkgs.writeText "doh-client.conf" ''
+    listen = [${clientListen}]
+
+    [upstream]
+    upstream_selector = "${cfg.client.upstreamSelector}"
+
+    ${clientUpstream}
+
+    [others]
+    bootstrap = [${clientBootstrap}]
+    passthrough = [${clientPassthrough}]
+    timeout = 30
+    no_cookies = true
+    no_ecs = false
+    no_ipv6 = false
+    no_user_agent = false
+    verbose = ${boolToString cfg.verbose}
+  '';
+  # See upstream: https://github.com/m13253/dns-over-https/blob/master/doh-server/doh-server.conf
+  serverConf = pkgs.writeText "doh-server.conf" ''
+    listen = [${serverListen}]
+    local_addr = ""
+    cert = ""
+    key = ""
+    path = "/dns-query"
+    upstream = [${serverUpstream}]
+    timeout = 10
+    tries = 3
+    verbose = ${boolToString cfg.verbose}
+    log_guessed_client_ip = false
+  '';
+
+in
+{
+  options = {
+    services.dns-over-https = {
+      verbose = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable logging";
+      };
+      client = mkOption {
+        description = "DNS-over-HTTPS Client";
+        type = types.submodule {
+          options = {
+            enable = mkEnableOption "DNS-over-HTTPS Client";
+            bootstrap = mkOption {
+              description = "Bootstrap DNS server to resolve the address of the upstream resolver";
+              type = types.listOf types.str;
+              default = [ "8.8.8.8:53" "8.8.4.4:53" ];
+              example = [
+                # Google's resolver
+                "8.8.8.8:53"
+                "8.8.4.4:53"
+                # CloudFlare's resolver
+                "1.1.1.1:53"
+                "1.0.0.1:53"
+              ];
+            };
+            listen = mkOption {
+              description = "DNS listen port";
+              type = types.listOf types.str;
+              default = [
+                "127.0.0.1:53"
+                "127.0.0.1:5380"
+                "[::1]:53"
+                "[::1]:5380"
+              ];
+              example = [ ":53" ];
+            };
+            upstreamSelector = mkOption {
+              type = types.enum [ "random" "weighted_round_robin" "lvs_weighted_round_robin" ];
+              description = "upstream selection algorithm";
+              default = "random";
+            };
+            upstream = mkOption {
+              description = "list of upstream servers to query";
+              type = with types; listOf(submodule {
+                options = {
+                  url = mkOption {
+                    type = str;
+                    description = "URL for the backend, usually 'https://.../dns-query'";
+                  };
+                  weight = mkOption {
+                    type = ints.u8;
+                    description =
+                      "weight should be in (0, 100], if upstream_selector is random, weight will be ignored";
+                    default = 50;
+                  };
+                };
+              });
+              default = [ { url = "https://cloudflare-dns.com/dns-query"; } ];
+              example = [
+                # Google's resolver, good ECS, good DNSSEC
+                { url = "https://dns.google/dns-query"; }
+                # CloudFlare's resolver, bad ECS, good DNSSEC
+                { url = "https://cloudflare-dns.com/dns-query"; }
+                # CloudFlare's resolver, bad ECS, good DNSSEC
+                { url = "https://1.1.1.1/dns-query"; }
+                # DNS.SB's resolver, good ECS, good DNSSEC
+                { url = "https://doh.dns.sb/dns-query"; }
+                # Quad9's resolver, bad ECS, good DNSSEC
+                { url = "https://9.9.9.9/dns-query"; }
+                # CloudFlare's resolver via Tor
+                { url = "https://dns4torpnlfs2ifuz2s2yf3fc7rdmsbhm6rw75euj35pac6ap25zgqad.onion/dns-query"; }
+              ];
+            };
+            passthrough = mkOption {
+              description =
+                "Domain names to directly pass to bootstrap servers, allowing captive portal detection to work";
+              type = types.listOf types.str;
+              default = [
+                "captive.apple.com"
+                "connectivitycheck.gstatic.com"
+                "detectportal.firefox.com"
+                "msftconnecttest.com"
+                "nmcheck.gnome.org"
+                "pool.ntp.org"
+                "time.apple.com"
+                "time.asia.apple.com"
+                "time.euro.apple.com"
+                "time.nist.gov"
+                "time.windows.com"
+              ];
+            };
+          };
+        };
+        default = {};
+      };
+      server = mkOption {
+        description = "DNS-over-HTTPS Server";
+        type = types.submodule {
+          options = {
+            enable = mkEnableOption "DNS-over-HTTPS Server";
+            listen = mkOption {
+              description = "HTTP listen port";
+              type = types.listOf types.str;
+              default = [ "127.0.0.1:8053" "[::1]:8053" ];
+              example = [ ":8053" ];
+            };
+            upstream = mkOption {
+              description = "Upstream DNS resolver";
+              type = types.listOf types.str;
+              default = [
+                "udp:1.1.1.1:53"
+                "udp:1.0.0.1:53"
+                "udp:8.8.8.8:53"
+                "udp:8.8.4.4:53"
+              ];
+              example = [ "udp:127.0.0.1:53" ];
+            };
+          };
+        };
+        default = {};
+      };
+    };
+  };
+
+  config = {
+    systemd.services.doh-client = mkIf cfg.client.enable {
+      description = "DNS-over-HTTPS Client";
+      after = [ "network.target" ];
+      before = [ "nss-lookup.target" ];
+      wants = [ "nss-lookup.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        ExecStart = "${pkgs.dns-over-https}/bin/doh-client -conf ${clientConf}";
+        DynamicUser = true;
+      };
+    };
+    systemd.services.doh-server = mkIf cfg.server.enable {
+      description = "DNS-over-HTTPS Server";
+      after = [ "network.target" ];
+      before = [ "nss-lookup.target" ];
+      wants = [ "nss-lookup.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        ExecStart = "${pkgs.dns-over-https}/bin/doh-server -conf ${serverConf}";
+        DynamicUser = true;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/dns-over-https.nix b/nixos/tests/dns-over-https.nix
new file mode 100644
index 000000000000..67f19bf4a0e9
--- /dev/null
+++ b/nixos/tests/dns-over-https.nix
@@ -0,0 +1,63 @@
+import ./make-test-python.nix ({ pkgs, ... }: let
+  domain = "example.com";
+  fakeIp = "203.0.113.42";
+in {
+  name = "dns-over-https";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ dwoffinden ];
+  };
+  nodes = {
+    server = { nodes, ... }:
+    {
+      services.unbound = {
+        enable = true;
+        extraConfig = ''
+          local-zone: "${domain}." static
+          local-data: "${domain}. 10800 IN A ${fakeIp}"
+        '';
+      };
+      services.dns-over-https = {
+        verbose = true;
+        server = {
+          enable = true;
+          listen = [ ":80" ];
+          upstream = [ "udp:127.0.0.1:53" ];
+        };
+      };
+      networking.firewall.allowedTCPPorts = [ 80 ];
+    };
+    client = { config, lib, nodes, ... }:
+    {
+      services.dns-over-https = {
+        verbose = true;
+        client = {
+          enable = true;
+          bootstrap = [];
+          listen = [ ":53" ];
+          upstream = [
+            { url = "http://${nodes.server.config.networking.primaryIPAddress}/dns-query"; }
+          ];
+        };
+      };
+    };
+  };
+  testScript = { nodes,  ... }: let
+    serverIp = nodes.server.config.networking.primaryIPAddress;
+  in ''
+    start_all()
+    server.wait_for_unit("unbound")
+    server.wait_for_unit("doh-server")
+    client.wait_for_unit("doh-client")
+
+    with subtest("Server correctly configured"):
+        assert "${fakeIp}" in server.succeed("host ${domain} localhost")
+
+    with subtest("Server returns correct result over HTTP"):
+        assert "${fakeIp}" in client.succeed(
+            "curl 'http://${serverIp}/dns-query?name=${domain}&type=A'"
+        )
+
+    with subtest("Client fetches correct result over HTTP"):
+        assert "${fakeIp}" in client.succeed("host ${domain} localhost")
+  '';
+})
diff --git a/pkgs/tools/networking/dns-over-https/default.nix b/pkgs/tools/networking/dns-over-https/default.nix
new file mode 100644
index 000000000000..6d4173f9a50c
--- /dev/null
+++ b/pkgs/tools/networking/dns-over-https/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "dns-over-https";
+  version = "2.2.2";
+  goPackagePath = "github.com/m13253/dns-over-https";
+  subPackages = [ "doh-client" "doh-server" ];
+  src = fetchFromGitHub {
+    owner = "m13253";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "12xklf7k07vlqbd7xv9p4c6385h874k8g5sagpcg891lib174bad";
+  };
+  vendorSha256 = "07jnrhrn45diw7mgscsiwagsdqbh0p69dnwx5bi10v2jrc66zkjd";
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/m13253/dns-over-https";
+    description = "High performance DNS over HTTPS client & server";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ dwoffinden ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22db2f6cfeed..1306f8114e48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20681,6 +20681,8 @@ in
 
   denemo = callPackage ../applications/audio/denemo { };
 
+  dns-over-https = callPackage ../tools/networking/dns-over-https { };
+
   dvdauthor = callPackage ../applications/video/dvdauthor { };
 
   dvdbackup = callPackage ../applications/video/dvdbackup { };
