From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] Fix mkDerivation integration
Date: Sat, 25 Mar 2023 01:13:56 +0000
Message-ID: <222981.patch.dad5189b99ad@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/dad5189b99ad642b6832177ec59fae9c8f834f5b
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset.nix                         |  1 +
 pkgs/stdenv/generic/make-derivation.nix | 11 ++++-------
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index 82f4bc102041..cab00412fa31 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -572,6 +572,7 @@ in {
       };
       components = removePrefix base entryPoint;
     in {
+      # TODO: Consider not exposing these properties and instead letting `mkDerivation` parse `src`, splitting the `outPath` itself. This would make this functionality more general.
       _root = root;
       _subpath = toSubpath components;
       outPath =
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 52ddc9bc434d..462ebc0083dc 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -438,18 +438,15 @@ else let
 
       inherit outputs;
 
-      ${if attrs ? src then "src" else null} =
-        if attrs.src ? _root && attrs.src ? _subpath then
-          attrs.src.root
-        else
-          attrs.src;
+      ${if attrs ? src._root && attrs.src ? _subpath then "src" else null} =
+        attrs.src._root;
 
       # TODO simplify by adding to unpackPhase instead.
       #      This wasn't done yet to avoid a mass rebuild while working on this.
-      postUnpack = if attrs.src ? _root && attrs.src ? _subpath && attrs.src._subpath != "./." then ''
+      ${if attrs ? src._root && attrs.src ? _subpath then "postUnpack" else null} = ''
         sourceRoot="$sourceRoot"/${lib.escapeShellArg attrs.src._subpath}
         ${attrs.postUnpack or ""}
-      '' else attrs.postUnpack or null;
+      '';
 
     } // lib.optionalAttrs (__contentAddressed) {
       inherit __contentAddressed;
