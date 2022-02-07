From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/pam: add pwquality format tests
Date: Mon, 07 Feb 2022 22:15:36 +0000
Message-ID: <158513.patch.12f069b61061@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513/commits/12f069b61061ee364a5ae9f899fa5929266fadee
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pwquality/pwquality-conf-format.nix       | 67 ++++++++++++++++++-
 pkgs/by-name/li/libpwquality/package.nix      |  3 +
 2 files changed, 69 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/pwquality/pwquality-conf-format.nix b/nixos/modules/security/pwquality/pwquality-conf-format.nix
index 0efdca40bd75..56eaca20e145 100644
--- a/nixos/modules/security/pwquality/pwquality-conf-format.nix
+++ b/nixos/modules/security/pwquality/pwquality-conf-format.nix
@@ -2,9 +2,10 @@
 
 let
   inherit (lib) types;
+  inherit (pkgs) testers;
 in
 
-{
+rec {
   type = types.submodule {
     freeformType =
       with types;
@@ -313,4 +314,68 @@ in
   # internal pam config expectations in `moduleSettingsType` at the top of
   # `nixos/modules/security/pam.nix`
   pamApply = d: lib.mapAttrs (_: v: if lib.isList v then toString v else v) (baseFilter d);
+
+  # tests adopted into libpwquality.passthru.tests.format
+  tests = {
+    generate-basic = testers.testEqualContents {
+      assertion = "basic settings match";
+      # attr -> list -> string
+      # attrs don't maintain order and are sorted alphabetically
+      expected = pkgs.writeText "expected" ''
+        badwords = foobar hunter42 password
+        enforce_for_root
+        minclass = 4
+        minlen = 10
+      '';
+      # matches settings in nixos test, keep in sync
+      actual = generate "actual" {
+        # numbers
+        minlen = 10;
+        minclass = 4;
+
+        # list of str
+        badwords = [
+          "foobar"
+          "hunter42"
+          "password"
+        ];
+
+        # bool
+        enforce_for_root = true;
+      };
+    };
+
+    generate-falsy = testers.testEqualContents {
+      assertion = "false should not appear";
+      expected = pkgs.writeText "expected" ''
+        difok = 0
+        local_users_only
+        ocredit = -1
+      '';
+      actual = generate "actual" {
+        # include
+        local_users_only = true;
+        # drop
+        enforce_for_root = false;
+        dictpath = null;
+        # potentially difficult numbers
+        ocredit = -1;
+        difok = 0;
+      };
+    };
+
+    pamApply-list-becomes-string = testers.testEqualContents {
+      assertion = "known list is converted to a space separated string for pam";
+      expected = pkgs.writeText "expected" "foobar hunter42 password";
+      actual =
+        pkgs.writeText "actual"
+          (pamApply {
+            badwords = [
+              "foobar"
+              "hunter42"
+              "password"
+            ];
+          }).badwords;
+    };
+  };
 }
diff --git a/pkgs/by-name/li/libpwquality/package.nix b/pkgs/by-name/li/libpwquality/package.nix
index 9e3e7d8cfd05..035646bf7535 100644
--- a/pkgs/by-name/li/libpwquality/package.nix
+++ b/pkgs/by-name/li/libpwquality/package.nix
@@ -12,6 +12,7 @@
   python3,
 
   nixosTests,
+  callPackage,
 }:
 
 # python binding generates a shared library which are unavailable with musl build
@@ -87,6 +88,8 @@ stdenv.mkDerivation rec {
 
   passthru.tests = {
     pam = nixosTests.pam-pwquality;
+    format =
+      (callPackage ../../../../nixos/modules/security/pwquality/pwquality-conf-format.nix { }).tests;
   };
 
   meta = with lib; {
