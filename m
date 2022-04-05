From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixosTests.logiops: add
Date: Tue, 05 Apr 2022 19:05:01 +0000
Message-ID: <167388.patch.d0eb378a36d2@nixpkgs.nixlore.dev>
In-Reply-To: <167388@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388/commits/d0eb378a36d2958c4d3ee467256a7a686459b8c5
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no negative test due to runner limitations.

I tried to hack on the runner for a bit but it got out of scope and I'm
not interested in learning more Python. My 'fork' of nixpkgs has a
logiops-nixos-xtra branch for anyone interested in poking the testing
more.
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/logiops.nix   | 56 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 nixos/tests/logiops.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3f19ed548121..3fdd83895a9f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -446,6 +446,7 @@ in {
   lldap = handleTest ./lldap.nix {};
   locate = handleTest ./locate.nix {};
   login = handleTest ./login.nix {};
+  logiops = handleTest ./logiops.nix {};
   logrotate = handleTest ./logrotate.nix {};
   loki = handleTest ./loki.nix {};
   luks = handleTest ./luks.nix {};
diff --git a/nixos/tests/logiops.nix b/nixos/tests/logiops.nix
new file mode 100644
index 000000000000..5a058fb507a6
--- /dev/null
+++ b/nixos/tests/logiops.nix
@@ -0,0 +1,56 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "logiops";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ ckie ];
+  };
+
+  nodes = {
+    main = { ... }: {
+      services.logiops = {
+        enable = true;
+
+        settings = {
+          devices = [{
+            name = "Wireless Mouse MX Master 3";
+
+            smartshift = {
+              on = true;
+              threshold = 20;
+            };
+
+            hiresscroll = {
+              hires = true;
+              invert = false;
+              target = false;
+            };
+
+            dpi = 1500;
+
+            buttons = [
+              {
+                cid = "0x53";
+                action = {
+                  type = "Keypress";
+                  keys = [ "KEY_FORWARD" ];
+                };
+              }
+              {
+                cid = "0x56";
+                action = {
+                  type = "Keypress";
+                  keys = [ "KEY_BACK" ];
+                };
+              }
+            ];
+          }];
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    with subtest("main machine should succeed"):
+      main.wait_for_unit("logid.service")
+  '';
+})
