From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: add nginx-media-types test
Date: Mon, 28 Nov 2022 10:12:15 +0000
Message-ID: <203433.patch.402e0aef7046@nixpkgs.nixlore.dev>
In-Reply-To: <203433@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433/commits/402e0aef7046a8321f918a15f0674c424edb5969
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/nginx-media-types.nix | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/tests/nginx-media-types.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e2d1748454e3..4bcf8a84e2c2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -572,6 +572,7 @@ in {
   nginx-etag = handleTest ./nginx-etag.nix {};
   nginx-globalredirect = handleTest ./nginx-globalredirect.nix {};
   nginx-http3 = handleTest ./nginx-http3.nix {};
+  nginx-media-types = handleTest ./nginx-media-types.nix {};
   nginx-modsecurity = handleTest ./nginx-modsecurity.nix {};
   nginx-njs = handleTest ./nginx-njs.nix {};
   nginx-proxyprotocol = handleTest ./nginx-proxyprotocol {};
diff --git a/nixos/tests/nginx-media-types.nix b/nixos/tests/nginx-media-types.nix
new file mode 100644
index 000000000000..6a693ba2f5b2
--- /dev/null
+++ b/nixos/tests/nginx-media-types.nix
@@ -0,0 +1,25 @@
+import ./make-test-python.nix ({lib, pkgs, ...}:
+{
+  name = "nginx-media-types";
+  meta.maintainers = with pkgs.lib.maintainers; [ izorkin ];
+
+  nodes = {
+    machine = { pkgs, ... }: {
+      services.nginx = {
+        enable = true;
+        defaultMimeTypes = "${pkgs.media-types}/etc/nginx/mime.types";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.start()
+
+    machine.wait_for_unit("nginx")
+
+    # Checking for duplicate media.types
+    machine.fail("journalctl --unit nginx --grep 'duplicate extension'")
+
+    machine.shutdown()
+  '';
+})
