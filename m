From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/79] nixos/containers-next: confirm that exposed hostnames also work for services like nginx
Date: Tue, 05 Oct 2021 19:47:08 +0000
Message-ID: <140669.patch.7ab5a0698b30@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/7ab5a0698b30e16ae11b446c8e8e495649727436
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-next.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index c37cacc87509..9885bcf54699 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -160,6 +160,15 @@ in {
       ];
     };
 
+    networking.firewall.allowedTCPPorts = [ 80 ];
+
+    services.nginx = {
+      enable = true;
+      virtualHosts."localhost" = {
+        locations."/".proxyPass = "http://container0:80";
+      };
+    };
+
     # Several nspawn machines to test different things:
     # * `container0': assign ULA IPv6 address (to demonstrate public addrs) and
     #   let nginx listen on it.
@@ -302,6 +311,7 @@ in {
         server.wait_until_succeeds(
             "curl -sSf 'http://[fd24::2]' | grep -q 'Welcome to nginx'"
         )
+        server.succeed("curl -sSf 'http://localhost' | grep -q 'Welcome to nginx'")
 
         server.succeed(
             "systemd-run -M container0 --pty --quiet -- /bin/sh --login -c 'test -w /var/empty'"
