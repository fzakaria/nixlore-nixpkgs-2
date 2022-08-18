From: "Luis Caldas" <luiseducaldas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Thu, 18 Aug 2022 15:21:08 +0000
Message-ID: <187300.patch.6f1aa9b04fba@nixpkgs.nixlore.dev>
In-Reply-To: <187300@nixpkgs.nixlore.dev>
References: <187300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187300/commits/6f1aa9b04fbae90a5145b8a102b1868ccae6c110
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/programs/chromium.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 436ee114aaaa..94e2b1cc11cf 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -76,9 +76,9 @@ in
 
       initialOpts = mkOption {
         type = types.attrs;
-        description = ''
+        description = lib.mdDoc ''
           Default preferences to be set at first startup.
-          <link xlink:href="https://support.google.com/chrome/a/answer/187948?hl=en">https://support.google.com/chrome/a/answer/187948?hl=en</link>
+          <https://support.google.com/chrome/a/answer/187948>
         '';
         default = {};
         example = literalExpression ''
@@ -119,8 +119,7 @@ in
       recommendedOpts = mkOption {
         type = types.attrs;
         description = ''
-          Recommended chromium policy options.
-          Recommended policies can be changed by the user.
+          Recommended chromium policy options which can be changed by the user.
         '';
         default = {};
         example = literalExpression ''
@@ -132,7 +131,6 @@ in
           }
         '';
       };
-
     };
   };
 
@@ -166,10 +164,8 @@ in
           folder:
             lib.mapAttrsToList (name: value: { name = "${folder}/${name}"; inherit value; }) commonStructure
         ) baseFolders;
-      in builtins.listToAttrs (lib.flatten fullListFiles);
+      in listToAttrs (lib.flatten fullListFiles);
 
     in allFiles;
-
   };
-
 }
