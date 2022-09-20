From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/strings: add getUnwrapped function
Date: Tue, 20 Sep 2022 14:35:53 +0000
Message-ID: <192086.patch.f276d8cf975c@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086/commits/f276d8cf975c8baaca77ec8c90cb74b7d28c7ea5
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `getUnwrapped` function acts a public interface for interacting with
the original paths of programs wrapped with `wrapProgram`.

This should make the naming scheme an implementation detail, so that
future changes to it won't require touching any package definition.
---
 lib/default.nix                                |  2 +-
 lib/strings.nix                                | 17 +++++++++++++++++
 pkgs/build-support/setup-hooks/make-wrapper.sh |  2 ++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index e2a93e63ac1f..0293cc06f15e 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -99,7 +99,7 @@ let
       escapeRegex escapeXML replaceChars lowerChars
       upperChars toLower toUpper addContextFrom splitString
       removePrefix removeSuffix versionOlder versionAtLeast
-      getName getVersion
+      getName getVersion getUnwrapped
       nameFromURL enableFeature enableFeatureAs withFeature
       withFeatureAs fixedWidthString fixedWidthNumber isStorePath
       toInt readPathsFromFile fileContents;
diff --git a/lib/strings.nix b/lib/strings.nix
index 295d98900e99..41f6d39c3333 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -607,6 +607,23 @@ rec {
       then parse x
       else x.version or (parse x.name);
 
+  /* Get the actual filepath of a program that has been been wrapped
+     with the standard `wrapProgram` Nixpkgs mechanism.
+
+     Note: If the program hasn't actually been wrapped, the function
+     will return a non-existing file.
+
+     Example:
+       getUnwrapped "${pkgs.dunst}/bin/dunst"
+       => "/nix/store/1kqyr6xblmpiqgwi1005b3fglkqav7s8-dunst-1.9.0/bin/.wrapped/dunst"
+  */
+  getUnwrapped = path:
+    let
+      name = builtins.baseNameOf path;
+      dir  = builtins.dirOf path;
+    in
+      "${dir}/.wrapped/${name}";
+
   /* Extract name with version from URL. Ask for separator which is
      supposed to start extension.
 
diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index d551f8f6657f..001529c3b3fc 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -213,6 +213,8 @@ wrapProgramShell() {
 
     assertExecutable "$prog"
 
+    # Note: If you change this, remember to update the
+    # definition of `getUnwrapped` in lib/strings.nix.
     hidden_dir="$(dirname "$prog")/.wrapped"
     hidden="$hidden_dir/$(basename "$prog")"
 
