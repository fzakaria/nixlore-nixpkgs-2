From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/switchTest: Also test init interface version
Date: Wed, 13 Sep 2023 17:16:46 +0000
Message-ID: <254993.patch.211e2d738bbb@nixpkgs.nixlore.dev>
In-Reply-To: <254993@nixpkgs.nixlore.dev>
References: <254993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254993/commits/211e2d738bbb9b19ce873203e8bc72c832072e15
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 7be0b4c7d3cc..ef50f93eee86 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -58,6 +58,10 @@ in {
       '');
 
       specialisation = rec {
+        brokenInitInterface.configuration.config.system.extraSystemBuilderCmds = ''
+          echo "systemd 0" > $out/init-interface-version
+        '';
+
         simpleService.configuration = {
           systemd.services.test = {
             wantedBy = [ "multi-user.target" ];
@@ -646,7 +650,11 @@ in {
         # invalid action fails the script
         switch_to_specialisation("${machine}", "", action="broken-action", fail=True)
         # no action fails the script
-        "Usage:" in machine.fail("${machine}/bin/switch-to-configuration")
+        assert "Usage:" in machine.fail("${machine}/bin/switch-to-configuration 2>&1")
+
+    with subtest("init interface version"):
+        # Do not try to switch to an invalid init interface version
+        assert "incompatible" in switch_to_specialisation("${machine}", "brokenInitInterface", fail=True)
 
     with subtest("services"):
         switch_to_specialisation("${machine}", "")
