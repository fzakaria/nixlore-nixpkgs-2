From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixosTests.chatwoot: init
Date: Sat, 24 Apr 2021 21:26:44 +0000
Message-ID: <120566.patch.6630fca80ba6@nixpkgs.nixlore.dev>
In-Reply-To: <120566@nixpkgs.nixlore.dev>
References: <120566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120566/commits/6630fca80ba6ee0908394fe80f871561cb78cabe
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/chatwoot.nix  | 38 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 nixos/tests/chatwoot.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f86cc2544dab..82614a682f6f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -64,6 +64,7 @@ in
   certmgr = handleTest ./certmgr.nix {};
   cfssl = handleTestOn ["x86_64-linux"] ./cfssl.nix {};
   charliecloud = handleTest ./charliecloud.nix {};
+  chatwoot = handleTest ./chatwoot.nix {};
   chromium = (handleTestOn ["x86_64-linux"] ./chromium.nix {}).stable or {};
   cjdns = handleTest ./cjdns.nix {};
   clickhouse = handleTest ./clickhouse.nix {};
diff --git a/nixos/tests/chatwoot.nix b/nixos/tests/chatwoot.nix
new file mode 100644
index 000000000000..df5e9f22620a
--- /dev/null
+++ b/nixos/tests/chatwoot.nix
@@ -0,0 +1,38 @@
+# This test runs chatwoot and checks if it works
+
+import ./make-test-python.nix ({ pkgs, lib, ...} : with lib; {
+  name = "chatwoot";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ mkg20001 ];
+  };
+
+  nodes = {
+    chatwoot = { ... }: {
+      imports = [ common/user-account.nix ];
+
+      virtualisation.memorySize = 4096;
+
+      services.chatwoot = {
+        enable = true;
+
+        domain = "chatwoot";
+        externalUrl = "http://chatwoot";
+        nginx = true;
+      };
+
+      services.nginx.virtualHosts.chatwoot = {
+        enableACME = mkForce false;
+      };
+    };
+  };
+
+  testScript = { nodes, ... }:
+    let
+      da = true;
+    in ''
+        chatwoot.start()
+        chatwoot.wait_for_unit("chatwoot-web.service")
+        chatwoot.wait_for_unit("chatwoot-worker.service")
+        chatwoot.wait_until_succeeds("curl -sSf http://chatwoot")
+      '';
+})
