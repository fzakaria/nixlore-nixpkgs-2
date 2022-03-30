From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/custom-ca: Split
Date: Wed, 30 Mar 2022 09:05:20 +0000
Message-ID: <166386.patch.07aa4dcee0c3@nixpkgs.nixlore.dev>
In-Reply-To: <166386@nixpkgs.nixlore.dev>
References: <166386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166386/commits/07aa4dcee0c35b06ed843dc241e497bf81b5aa8e
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run each browser check as a separate NixOS test.

This fixes a problem in which one browser starts up before the previous
browser is finished exiting, exhausting a resource and causing a
spurious test failure.

As a bonus, splitting the test
  * Gives more signal about exactly what's broken in the pass/fail status,
  * Makes it easier to quickly diagnose test failures,
  * Makes development iteration faster,
  * Allows concurrent test execution, which makes the test finish sooner
    when parallel builds are enabled.
  * Would allow each browser's test to be included in its nixpkgs
    passthru.tests, if desired (not done in this commit).
---
 nixos/tests/custom-ca.nix | 62 +++++++++++++++++++--------------------
 1 file changed, 31 insertions(+), 31 deletions(-)

diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
index a55449a397a7..fa9fe8b5110c 100644
--- a/nixos/tests/custom-ca.nix
+++ b/nixos/tests/custom-ca.nix
@@ -3,7 +3,13 @@
 # (via Midori). The test checks that certificates issued by a custom trusted
 # CA are accepted but those from an unknown CA are rejected.
 
-import ./make-test-python.nix ({ pkgs, lib, ... }:
+{ system ? builtins.currentSystem,
+  config ? {},
+  pkgs ? import ../.. { inherit system config; }
+}:
+
+with import ../lib/testing-python.nix { inherit system pkgs; };
+with pkgs.lib;
 
 let
   makeCert = { caName, domain }: pkgs.runCommand "example-cert"
@@ -70,8 +76,8 @@ let
 
 in
 
-{
-  name = "custom-ca";
+mapAttrs (browser: testParams: makeTest {
+  name = "custom-ca-${browser}";
   meta.maintainers = with lib.maintainers; [ rnhmjoj ];
 
   enableOCR = true;
@@ -110,10 +116,7 @@ in
 
       environment.systemPackages = with pkgs; [
         xdotool
-        firefox
-        chromium
-        qutebrowser
-        midori
+        pkgs."${browser}"
       ];
     };
 
@@ -151,29 +154,26 @@ in
     with subtest("Unknown CA is untrusted in curl"):
         machine.fail("curl -fv https://bad.example.com")
 
-    browsers = {
-      "firefox": "Security Risk",
-      "chromium": "not private",
-      "qutebrowser -T": "Certificate error",
-      "midori": "Security"
-    }
-
     machine.wait_for_x()
-    for command, error in browsers.items():
-        browser = command.split()[0]
-        with subtest("Good certificate is trusted in " + browser):
-            execute_as(
-                "alice", f"{command} https://good.example.com >&2 &"
-            )
-            wait_for_window_as("alice", browser)
-            machine.wait_for_text("It works!")
-            machine.screenshot("good" + browser)
-            execute_as("alice", "xdotool key ctrl+w")  # close tab
-
-        with subtest("Unknown CA is untrusted in " + browser):
-            execute_as("alice", f"{command} https://bad.example.com >&2 &")
-            machine.wait_for_text(error)
-            machine.screenshot("bad" + browser)
-            machine.succeed("pkill -f " + browser)
+
+    command = "${browser} ${testParams.args or ""}"
+    with subtest("Good certificate is trusted in ${browser}"):
+        execute_as(
+            "alice", f"{command} https://good.example.com >&2 &"
+        )
+        wait_for_window_as("alice", "${browser}")
+        machine.wait_for_text("It works!")
+        machine.screenshot("good${browser}")
+        execute_as("alice", "xdotool key ctrl+w")  # close tab
+
+    with subtest("Unknown CA is untrusted in ${browser}"):
+        execute_as("alice", f"{command} https://bad.example.com >&2 &")
+        machine.wait_for_text("${testParams.error}")
+        machine.screenshot("bad${browser}")
   '';
-})
+}) {
+  firefox = { error = "Security Risk"; };
+  chromium = { error = "not private"; };
+  qutebrowser = { args = "-T"; error = "Certificate error"; };
+  midori = { error = "Security"; };
+}
