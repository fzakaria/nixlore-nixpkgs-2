From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] nixos/tests/common/etag: simplify test by only using curl
Date: Tue, 21 Mar 2023 13:42:01 +0000
Message-ID: <222354.patch.e51d1a50cbe9@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354/commits/e51d1a50cbe99ced237b9e6d04bb7b89f9e4566f
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/common/etag/default.nix       | 74 +++++++++--------------
 nixos/tests/common/etag/test-1/index.html |  3 -
 nixos/tests/common/etag/test-1/index.txt  |  1 +
 nixos/tests/common/etag/test-1/script.js  |  1 -
 nixos/tests/common/etag/test-2/index.html |  3 -
 nixos/tests/common/etag/test-2/index.txt  |  1 +
 nixos/tests/common/etag/test-2/script.js  |  1 -
 7 files changed, 31 insertions(+), 53 deletions(-)
 delete mode 100644 nixos/tests/common/etag/test-1/index.html
 create mode 100644 nixos/tests/common/etag/test-1/index.txt
 delete mode 100644 nixos/tests/common/etag/test-1/script.js
 delete mode 100644 nixos/tests/common/etag/test-2/index.html
 create mode 100644 nixos/tests/common/etag/test-2/index.txt
 delete mode 100644 nixos/tests/common/etag/test-2/script.js

diff --git a/nixos/tests/common/etag/default.nix b/nixos/tests/common/etag/default.nix
index 553364d3ad39..a2ded9ad0e67 100644
--- a/nixos/tests/common/etag/default.nix
+++ b/nixos/tests/common/etag/default.nix
@@ -4,69 +4,53 @@ import ../../make-test-python.nix {
   inherit name;
 
   nodes = {
-    server = { lib, pkgs, ... } @ args: with lib; {
+    server = { lib, pkgs, config, ... } @ args: with lib; {
       options.test-support.etag.root = mkOption {
         default = ./test-1;
       };
 
-      config = serverConfig args // {
+      imports = [
+        (serverConfig args)
+      ];
+
+      config = {
         specialisation.test-2.configuration = {
           test-support.etag.root = ./test-2;
         };
 
         networking.firewall.allowedTCPPorts = [ 80 ];
-      };
-    };
-
-    client = { pkgs, lib, ... }: {
-      virtualisation.memorySize = 512;
-
-      environment.systemPackages = let
-        testRunner = pkgs.writers.writePython3Bin "test-runner" {
-          libraries = [ pkgs.python3Packages.selenium ];
-        } ''
-          import os
-          import time
-
-          from selenium.webdriver import Firefox
-          from selenium.webdriver.firefox.options import Options
 
-          options = Options()
-          options.add_argument('--headless')
-          driver = Firefox(options=options)
-
-          driver.implicitly_wait(20)
-          driver.get('http://server')
-          driver.find_element_by_xpath('//div[@foo="1"]')
-          open('/tmp/test-1-complete', 'w').close()
-
-          while not os.path.exists('/tmp/test-2-ready'):
-              time.sleep(0.5)
-
-          driver.get('http://server')
-          driver.find_element_by_xpath('//div[@foo="2"]')
-          open('/tmp/test-2-complete', 'w').close()
-        '';
-      in [ pkgs.firefox-unwrapped pkgs.geckodriver testRunner ];
     };
   };
 
   testScript = { nodes, ... }: let
-    inherit (nodes.server.config.system.build) toplevel;
+    inherit (nodes.server.system.build) toplevel;
   in ''
     start_all()
 
     server.wait_for_unit("multi-user.target")
-    client.wait_for_unit("multi-user.target")
-
-    client.execute("test-runner &")
-    client.wait_for_file("/tmp/test-1-complete")
-
-    server.succeed(
-        "${toplevel}/specialisation/test-2/bin/switch-to-configuration test"
-    )
 
-    client.succeed("touch /tmp/test-2-ready")
-    client.wait_for_file("/tmp/test-2-complete")
+    def check_etag(url):
+        etag = server.succeed(
+            "curl --fail -v '{}' 2>&1 | sed -n -e \"s/^< etag: *//ip\"".format(
+                url
+            )
+        )
+        etag = etag.strip()
+        http_code = server.succeed(
+            "curl --fail --silent --show-error -o /dev/null -w \"%{{http_code}}\" --head -H 'If-None-Match: {}' {}".format(
+                etag, url
+            )
+        )
+        assert int(http_code) == 304, "HTTP code is {}, expected 304".format(http_code)
+        return etag
+
+    with subtest("check ETag if serving Nix store paths"):
+        first_etag = check_etag("http://server/index.txt")
+        server.succeed(
+            "${toplevel}/specialisation/test-2/bin/switch-to-configuration test"
+        )
+        second_etag = check_etag("http://server/index.txt")
+        assert first_etag != second_etag, "ETags are the same"
   '';
 }
diff --git a/nixos/tests/common/etag/test-1/index.html b/nixos/tests/common/etag/test-1/index.html
deleted file mode 100644
index e498ee8bd578..000000000000
--- a/nixos/tests/common/etag/test-1/index.html
+++ /dev/null
@@ -1,3 +0,0 @@
-<!DOCTYPE html>
-<div id="container"></div>
-<script src="script.js"></script>
diff --git a/nixos/tests/common/etag/test-1/index.txt b/nixos/tests/common/etag/test-1/index.txt
new file mode 100644
index 000000000000..d00491fd7e5b
--- /dev/null
+++ b/nixos/tests/common/etag/test-1/index.txt
@@ -0,0 +1 @@
+1
diff --git a/nixos/tests/common/etag/test-1/script.js b/nixos/tests/common/etag/test-1/script.js
deleted file mode 100644
index 8cbe4e825b28..000000000000
--- a/nixos/tests/common/etag/test-1/script.js
+++ /dev/null
@@ -1 +0,0 @@
-document.getElementById('container').setAttribute('foo', '1');
diff --git a/nixos/tests/common/etag/test-2/index.html b/nixos/tests/common/etag/test-2/index.html
deleted file mode 100644
index e498ee8bd578..000000000000
--- a/nixos/tests/common/etag/test-2/index.html
+++ /dev/null
@@ -1,3 +0,0 @@
-<!DOCTYPE html>
-<div id="container"></div>
-<script src="script.js"></script>
diff --git a/nixos/tests/common/etag/test-2/index.txt b/nixos/tests/common/etag/test-2/index.txt
new file mode 100644
index 000000000000..0cfbf08886fc
--- /dev/null
+++ b/nixos/tests/common/etag/test-2/index.txt
@@ -0,0 +1 @@
+2
diff --git a/nixos/tests/common/etag/test-2/script.js b/nixos/tests/common/etag/test-2/script.js
deleted file mode 100644
index 930cf89af0e1..000000000000
--- a/nixos/tests/common/etag/test-2/script.js
+++ /dev/null
@@ -1 +0,0 @@
-document.getElementById('container').setAttribute('foo', '2');
