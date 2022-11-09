From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/crater: add test
Date: Wed, 09 Nov 2022 13:36:25 +0000
Message-ID: <200379.patch.773cd7866e16@nixpkgs.nixlore.dev>
In-Reply-To: <200379@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379/commits/773cd7866e16cbbe602e2e4d35f911a13ba51a76
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/crater.nix    | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/tests/crater.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 12e386f1c2d5..6a3c30ea02a5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -156,6 +156,7 @@ in {
   corerad = handleTest ./corerad.nix {};
   coturn = handleTest ./coturn.nix {};
   couchdb = handleTest ./couchdb.nix {};
+  crater = handleTest ./crater.nix {};
   cri-o = handleTestOn ["aarch64-linux" "x86_64-linux"] ./cri-o.nix {};
   cups-pdf = handleTest ./cups-pdf.nix {};
   custom-ca = handleTest ./custom-ca.nix {};
diff --git a/nixos/tests/crater.nix b/nixos/tests/crater.nix
new file mode 100644
index 000000000000..21544c719de3
--- /dev/null
+++ b/nixos/tests/crater.nix
@@ -0,0 +1,25 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "crater";
+  meta = with lib; {
+    maintainers = with maintainers; [ onny ];
+  };
+
+  nodes = {
+    crater = { config, pkgs, ... }: {
+      services.crater.enable = true;
+      environment.systemPackages = [ pkgs.curl ];
+    };
+  };
+
+  testScript = ''
+    crater.start()
+    crater.wait_for_unit("caddy.service")
+    crater.wait_for_unit("phpfpm-crater.service")
+    crater.wait_for_open_port(80)
+    crater.wait_for_unit("multi-user.target")
+    with subtest("Check that the Crater webserver can be reached."):
+        assert "Redirecting to" in crater.succeed(
+            "curl -sSf http://localhost"
+        )
+  '';
+})
