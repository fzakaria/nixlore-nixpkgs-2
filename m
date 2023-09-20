From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.sudo-rs: fix syntax
Date: Wed, 20 Sep 2023 11:59:06 +0000
Message-ID: <256294.patch.61536e7a1ff1@nixpkgs.nixlore.dev>
In-Reply-To: <256294@nixpkgs.nixlore.dev>
References: <256294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256294/commits/61536e7a1ff197ff11141dee6273eec76b2c1d85
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sudo-rs.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/sudo-rs.nix b/nixos/tests/sudo-rs.nix
index 334a2d0fa3ea..150c0d5b4f1d 100644
--- a/nixos/tests/sudo-rs.nix
+++ b/nixos/tests/sudo-rs.nix
@@ -1,5 +1,5 @@
 # Some tests to ensure sudo is working properly.
-{ pkgs, sudo-rs, ... }:
+{ pkgs, ... }:
 let
   inherit (pkgs.lib) mkIf optionalString;
   password = "helloworld";
@@ -24,7 +24,7 @@ in
 
         security.sudo = {
           enable = true;
-          package = sudo-rs;
+          package = pkgs.sudo-rs;
           wheelNeedsPassword = false;
 
           extraRules = [
@@ -55,7 +55,7 @@ in
       };
 
       security.sudo = {
-        package = sudo-rs;
+        package = pkgs.sudo-rs;
         enable = true;
         wheelNeedsPassword = false;
         execWheelOnly = true;
@@ -93,5 +93,5 @@ in
 
         with subtest("non-wheel users should be unable to run sudo thanks to execWheelOnly"):
             strict.fail('faketty -- su - noadmin -c "sudo --help"')
-      '';;
+      '';
   })
