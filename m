From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/switchTest: Also test systemd restarts
Date: Wed, 13 Sep 2023 17:16:47 +0000
Message-ID: <254993.patch.e0717ce857af@nixpkgs.nixlore.dev>
In-Reply-To: <254993@nixpkgs.nixlore.dev>
References: <254993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254993/commits/e0717ce857afab4a72a1d2b1e69d91e482b3370d
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index ef50f93eee86..1ecf00d158cc 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -62,6 +62,10 @@ in {
           echo "systemd 0" > $out/init-interface-version
         '';
 
+        modifiedSystemConf.configuration.systemd.extraConfig = ''
+          # Hello world!
+        '';
+
         simpleService.configuration = {
           systemd.services.test = {
             wantedBy = [ "multi-user.target" ];
@@ -656,6 +660,11 @@ in {
         # Do not try to switch to an invalid init interface version
         assert "incompatible" in switch_to_specialisation("${machine}", "brokenInitInterface", fail=True)
 
+    with subtest("systemd restarts"):
+        # systemd is restarted when its system.conf changes
+        out = switch_to_specialisation("${machine}", "modifiedSystemConf")
+        assert_contains(out, "restarting systemd...")
+
     with subtest("services"):
         switch_to_specialisation("${machine}", "")
         # Nothing happens when nothing is changed
