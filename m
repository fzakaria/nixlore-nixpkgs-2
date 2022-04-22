From: "luis de siqueira" <luis@pleme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add ruby_2_4 with bad hash
Date: Fri, 22 Apr 2022 00:07:42 +0000
Message-ID: <169657.patch.53180f15fe56@nixpkgs.nixlore.dev>
In-Reply-To: <169657@nixpkgs.nixlore.dev>
References: <169657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169657/commits/53180f15fe562854aaedfb21a6e307ad098fd8c1
X-GitHub-Login: drzln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/ruby/default.nix |  2 +-
 .../interpreters/ruby/ruby-version.nix        | 27 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 82fcd8de16ad..d66ba3b8e050 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -310,7 +310,7 @@ let
 
 in
 {
-  ruby_2_4_4 = generic {
+  ruby_2_4 = generic {
     version = rubyVersion "2" "4" "4" "";
     sha256 = "042xrdk7hsv4072bayz3f8ffqh61i8zlhvck10nfshllq063n877";
   };
diff --git a/pkgs/development/interpreters/ruby/ruby-version.nix b/pkgs/development/interpreters/ruby/ruby-version.nix
index b1cbbfc216dc..967b99ede458 100644
--- a/pkgs/development/interpreters/ruby/ruby-version.nix
+++ b/pkgs/development/interpreters/ruby/ruby-version.nix
@@ -14,12 +14,12 @@ let
           isPosInt = num:
             0 == stringLength
               (replaceStrings
-              ["0" "1" "2" "3" "4" "5" "6" "7" "8" "9"]
-              [""  ""  ""  ""  ""  ""  ""  ""  ""  "" ]
-              num);
+                [ "0" "1" "2" "3" "4" "5" "6" "7" "8" "9" ]
+                [ "" "" "" "" "" "" "" "" "" "" ]
+                num);
         in
-          if hasPrefix "p" tail && isPosInt p then p
-          else null;
+        if hasPrefix "p" tail && isPosInt p then p
+        else null;
 
       # Shortcuts
       majMin = "${major}.${minor}";
@@ -42,13 +42,13 @@ let
         let
           base = "v${major}_${minor}_${tiny}";
         in
-          if patchLevel != null then
-            "${base}_${patchLevel}"
+        if patchLevel != null then
+          "${base}_${patchLevel}"
+        else
+          if tail != "" then
+            "${base}_${tail}"
           else
-            if tail != "" then
-              "${base}_${tail}"
-            else
-              base;
+            base;
 
       # Implements the builtins.toString interface.
       __toString = self:
@@ -57,7 +57,8 @@ let
             "-p${self.patchLevel}"
           else if self.tail != "" then
             "-${self.tail}"
-          else "");
+          else ""
+        );
     };
 in
-  rubyVersion
+rubyVersion
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cfa868fa4b8..7442d1029441 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14408,12 +14408,14 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   })
     ruby_2_7
+    ruby_2_4
     ruby_3_0
     ruby_3_1;
 
   ruby = ruby_2_7;
   rubyPackages = rubyPackages_2_7;
 
+  rubyPackages_2_4 = recurseIntoAttrs ruby_2_4.gems;
   rubyPackages_2_7 = recurseIntoAttrs ruby_2_7.gems;
   rubyPackages_3_0 = recurseIntoAttrs ruby_3_0.gems;
   rubyPackages_3_1 = recurseIntoAttrs ruby_3_1.gems;
