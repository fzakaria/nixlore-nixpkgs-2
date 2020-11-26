From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/pam: use control type for existing options
Date: Thu, 26 Nov 2020 23:53:22 +0000
Message-ID: <105098.patch.92e08e4f80f7@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098/commits/92e08e4f80f79b6d0c066740162a844e0a6e2dd1
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 86da67388421..a8ddf86c07ba 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -17,15 +17,17 @@ let
   ];
   action = types.either types.int (types.enum ["ignore" "bad" "die" "ok" "done" "reset"]);
 
+  controlType = types.either
+    (types.enum [ "required" "requisite" "sufficient" "optional" "include" "substack" ])
+    (types.addCheck (types.attrsOf action) (x: all returnCode.check (attrNames x)));
+
   pamEntry = types.submodule {
     options = {
       entryType = mkOption {
         type = types.enum [ "account" "auth" "password" "session" ];
       };
       control = mkOption {
-        type = types.either
-          (types.enum [ "required" "requisite" "sufficient" "optional" "include" "substack" ])
-          (types.addCheck (types.attrsOf action) (x: all returnCode.check (attrNames x)));
+        type = controlType;
       };
       path = mkOption {
         type = types.str; # Not types.path, to support builtin modules (e.g. pam_unix.so)
@@ -730,7 +732,7 @@ in {
 
       control = mkOption {
         default = "sufficient";
-        type = types.enum [ "required" "requisite" "sufficient" "optional" ];
+        type = controlType;
         description = ''
           This option sets pam "control".
           If you want to have multi factor authentication, use "required".
@@ -809,7 +811,7 @@ in {
 
       control = mkOption {
         default = "sufficient";
-        type = types.enum [ "required" "requisite" "sufficient" "optional" ];
+        type = controlType;
         description = ''
           This option sets pam "control".
           If you want to have multi factor authentication, use "required".
@@ -874,7 +876,7 @@ in {
       };
       control = mkOption {
         default = "sufficient";
-        type = types.enum [ "required" "requisite" "sufficient" "optional" ];
+        type = controlType;
         description = ''
           This option sets pam "control".
           If you want to have multi factor authentication, use "required".
