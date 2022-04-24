From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linkFarm: allow entries to be an attrset
Date: Sun, 24 Apr 2022 04:05:26 +0000
Message-ID: <170048.patch.a93aed5bab97@nixpkgs.nixlore.dev>
In-Reply-To: <170048@nixpkgs.nixlore.dev>
References: <170048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170048/commits/a93aed5bab972d3b5201d6067ecec998d8d62eaa
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 32 +++++++++++++++++--------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 31313a30fa13..bd74ff7bb532 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -458,8 +458,11 @@ rec {
    *
    * This creates a simple derivation with symlinks to all inputs.
    *
-   * entries is a list of attribute sets like
-   * { name = "name" ; path = "/nix/store/..."; }
+   * entries can be a list of attribute sets like
+   * [ { name = "name" ; path = "/nix/store/..."; } ]
+   *
+   * or an attribute set name -> path like:
+   * { name = "/nix/store/..."; other = "/nix/store/..."; }
    *
    * Example:
    *
@@ -475,17 +478,26 @@ rec {
    *
    * See the note on symlinkJoin for the difference between linkFarm and symlinkJoin.
    */
-   linkFarm = name: entries: runCommand name {
-     preferLocalBuild = true;
-     allowSubstitutes = false;
-     passthru = lib.listToAttrs (map (x: lib.nameValuePair x.name x.path) entries);
+  linkFarm = name: entries:
+  let
+    entries' =
+      if (lib.isAttrs entries) then entries
+      else if (lib.isList entries) then lib.listToAttrs (map (x: lib.nameValuePair x.name x.path) entries)
+      else throw "linkFarm entries must be either attrs or a list!";
+
+    linkCommands = lib.mapAttrsToList (name: path: ''
+      mkdir -p "$(dirname ${lib.escapeShellArg "${name}"})"
+      ln -s ${lib.escapeShellArg "${path}"} ${lib.escapeShellArg "${name}"}
+    '') entries';
+  in
+  runCommand name {
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+    passthru.entries = entries';
    } ''
     mkdir -p $out
     cd $out
-    ${lib.concatMapStrings (x: ''
-      mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
-      ln -s ${lib.escapeShellArg "${x.path}"} ${lib.escapeShellArg x.name}
-    '') entries}
+    ${lib.concatStrings linkCommands}
   '';
 
   /*
