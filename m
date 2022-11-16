From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] linkFarm: add entries to passthru
Date: Wed, 16 Nov 2022 03:47:42 +0000
Message-ID: <201440.patch.28423435d13c@nixpkgs.nixlore.dev>
In-Reply-To: <201440@nixpkgs.nixlore.dev>
References: <201440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201440/commits/28423435d13cf1398f71e0c8566d15b27c0f6949
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index a8c291b82324..2a6e3b1040ca 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -482,14 +482,18 @@ rec {
    *
    * See the note on symlinkJoin for the difference between linkFarm and symlinkJoin.
    */
-  linkFarm = name: entries: runCommand name { preferLocalBuild = true; allowSubstitutes = false; }
-    ''mkdir -p $out
-      cd $out
-      ${lib.concatMapStrings (x: ''
-          mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
-          ln -s ${lib.escapeShellArg "${x.path}"} ${lib.escapeShellArg x.name}
-      '') entries}
-    '';
+   linkFarm = name: entries: runCommand name {
+     preferLocalBuild = true;
+     allowSubstitutes = false;
+     passthru = lib.listToAttrs (map (x: lib.nameValuePair x.name x.path) entries);
+   } ''
+    mkdir -p $out
+    cd $out
+    ${lib.concatMapStrings (x: ''
+      mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
+      ln -s ${lib.escapeShellArg "${x.path}"} ${lib.escapeShellArg x.name}
+    '') entries}
+  '';
 
   /*
    * Easily create a linkFarm from a set of derivations.
