From: "Kid" <44045911+kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/fish: remove `promptInit` in favor of `interactiveShellInit`
Date: Sun, 08 Aug 2021 16:20:14 +0000
Message-ID: <133161.patch.666e4a275278@nixpkgs.nixlore.dev>
In-Reply-To: <133161@nixpkgs.nixlore.dev>
References: <133161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133161/commits/666e4a2752788d03b61d9efd9279841f60d7b401
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 8dd7101947fa..dbe84c5bdb9b 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -43,6 +43,14 @@ in
 
 {
 
+  imports = [
+    (mkRemovedOptionModule [ "programs" "fish" "promptInit" ] ''
+      Prompt is now configured through the
+        programs.fish.interactiveShellInit
+      option. Please change to use that instead.
+    '')
+  ];
+
   options = {
 
     programs.fish = {
@@ -133,14 +141,6 @@ in
         type = types.lines;
       };
 
-      promptInit = mkOption {
-        default = "";
-        description = ''
-          Shell script code used to initialise fish prompt.
-        '';
-        type = types.lines;
-      };
-
     };
 
   };
@@ -227,7 +227,6 @@ in
 
           ${sourceEnv "interactiveShellInit"}
 
-          ${cfg.promptInit}
           ${cfg.interactiveShellInit}
 
           # and leave a note so we don't source this config section again from
