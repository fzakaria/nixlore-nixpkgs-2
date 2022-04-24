From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linkFarm: add entries to passthru
Date: Sun, 24 Apr 2022 04:05:25 +0000
Message-ID: <170048.patch.b54257fb36b7@nixpkgs.nixlore.dev>
In-Reply-To: <170048@nixpkgs.nixlore.dev>
References: <170048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170048/commits/b54257fb36b7d2c05778e6ff177dffad965186f4
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index e73cb9c5decb..31313a30fa13 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -475,14 +475,18 @@ rec {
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
