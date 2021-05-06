From: "Yannick Markus" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/_6tunnel: add test
Date: Thu, 06 May 2021 08:16:43 +0000
Message-ID: <121895.patch.b62f6a18f6cd@nixpkgs.nixlore.dev>
In-Reply-To: <121895@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895/commits/b62f6a18f6cddbe29797f6d725208aef837fa339
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/6tunnel.nix   | 45 +++++++++++++++++++++++++++++++++++++++
 nixos/tests/all-tests.nix |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 nixos/tests/6tunnel.nix

diff --git a/nixos/tests/6tunnel.nix b/nixos/tests/6tunnel.nix
new file mode 100644
index 000000000000..fb966c9d4579
--- /dev/null
+++ b/nixos/tests/6tunnel.nix
@@ -0,0 +1,45 @@
+import ./make-test-python.nix ({ pkgs, lib, ... } : {
+  name = "6tunnel";
+  meta.maintainers = with pkgs.lib.maintainers; [ ymarkus ];
+
+  nodes = {
+
+    client = { ... }: {
+      networking.enableIPv6 = false;
+    };
+
+    tunnel = { ... }: {
+      services._6tunnel = {
+        tunnels = [
+          # to check if CAP_NET_BIND_SERVICE works
+          { port = 80; remoteHost = "webhost"; }
+          # to check if "remotePort" works
+          { port = 8080; remoteHost = "webhost"; remotePort = 80; }
+        ];
+        openFirewall = true;
+      };
+    };
+
+    webhost = { ... }: {
+      networking.firewall.enable = false;
+      services.httpd = {
+        enable = true;
+        adminAddr = "foo@example.org";
+      };
+    };
+
+  };
+
+  testScript = ''
+    start_all()
+
+    client.wait_for_unit("network.target")
+    tunnel.wait_for_unit("6tunnel-80")
+    tunnel.wait_for_unit("6tunnel-8080")
+    webhost.wait_for_unit("httpd")
+
+    # test if we can curl the webserver
+    client.succeed("curl http://tunnel:80/")
+    client.succeed("curl http://tunnel:8080/")
+  '';
+})
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e39c525a604a..4b98ae818bd4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -22,6 +22,7 @@ let
 in
 {
   _3proxy = handleTest ./3proxy.nix {};
+  _6tunnel = handleTest ./6tunnel.nix {};
   acme = handleTest ./acme.nix {};
   agda = handleTest ./agda.nix {};
   airsonic = handleTest ./airsonic.nix {};
