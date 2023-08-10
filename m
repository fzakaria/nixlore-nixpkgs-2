From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests: add sayura to fcitx5 tests
Date: Thu, 10 Aug 2023 08:46:33 +0000
Message-ID: <248318.patch.d6713498c929@nixpkgs.nixlore.dev>
In-Reply-To: <248318@nixpkgs.nixlore.dev>
References: <248318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248318/commits/d6713498c92919b3e0548b456b327191846d4c24
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fcitx5/default.nix | 23 ++++++++++++++++-------
 nixos/tests/fcitx5/profile     |  4 ++++
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/fcitx5/default.nix b/nixos/tests/fcitx5/default.nix
index 9b000da48eaf..4bde1d42238e 100644
--- a/nixos/tests/fcitx5/default.nix
+++ b/nixos/tests/fcitx5/default.nix
@@ -1,5 +1,5 @@
 import ../make-test-python.nix ({ lib, ... }:
-rec {
+{
   name = "fcitx5";
   meta.maintainers = with lib.maintainers; [ nevivurn ];
 
@@ -30,11 +30,12 @@ rec {
 
     i18n.inputMethod = {
       enabled = "fcitx5";
-      fcitx5.addons = [
-        pkgs.fcitx5-chinese-addons
-        pkgs.fcitx5-hangul
-        pkgs.fcitx5-m17n
-        pkgs.fcitx5-mozc
+      fcitx5.addons = with pkgs; [
+        fcitx5-chinese-addons
+        fcitx5-hangul
+        fcitx5-m17n
+        fcitx5-mozc
+        fcitx5-sayura
       ];
     };
   };
@@ -121,6 +122,14 @@ rec {
             machine.send_chars("ka\n")
             machine.sleep(1)
 
+            ### Switch to Sayura
+            machine.send_key("alt-shift")
+            machine.sleep(1)
+
+            ### Enter ග
+            machine.send_chars("g\n")
+            machine.sleep(1)
+
             ### Turn off Fcitx
             machine.send_key("ctrl-spc")
             machine.sleep(1)
@@ -132,7 +141,7 @@ rec {
 
             ### Verify that file contents are as expected
             file_content = machine.succeed("cat ${user.home}/fcitx_test.out")
-            assert file_content == "☺一下한कか\n"
+            assert file_content == "☺一下한कかග\n"
       ''
   ;
 })
diff --git a/nixos/tests/fcitx5/profile b/nixos/tests/fcitx5/profile
index 1b48c634e0eb..6b9a6f527add 100644
--- a/nixos/tests/fcitx5/profile
+++ b/nixos/tests/fcitx5/profile
@@ -23,5 +23,9 @@ Layout=us
 Name=mozc
 Layout=us
 
+[Groups/0/Items/5]
+Name=sayura
+Layout=us
+
 [GroupOrder]
 0=NixOS_test
