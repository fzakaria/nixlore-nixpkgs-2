From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] Make the mkDerivation src behavior more lazy
Date: Sat, 25 Mar 2023 01:13:59 +0000
Message-ID: <222981.patch.d3d3b8b23c5b@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/d3d3b8b23c5b22f775c743b65ee2e5626cce7c20
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 462ebc0083dc..f5c6352cdefe 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -438,15 +438,22 @@ else let
 
       inherit outputs;
 
-      ${if attrs ? src._root && attrs.src ? _subpath then "src" else null} =
-        attrs.src._root;
+      ${if attrs ? src then "src" else null} =
+        if attrs ? src._root && attrs.src ? _subpath then
+          attrs.src._root
+        else
+          attrs.src;
 
       # TODO simplify by adding to unpackPhase instead.
       #      This wasn't done yet to avoid a mass rebuild while working on this.
-      ${if attrs ? src._root && attrs.src ? _subpath then "postUnpack" else null} = ''
-        sourceRoot="$sourceRoot"/${lib.escapeShellArg attrs.src._subpath}
-        ${attrs.postUnpack or ""}
-      '';
+      ${if attrs ? src then "postUnpack" else null} =
+        if attrs ? src._root && attrs.src ? _subpath then
+          ''
+            sourceRoot="$sourceRoot"/${lib.escapeShellArg attrs.src._subpath}
+            ${attrs.postUnpack or ""}
+          ''
+        else
+          attrs.postUnpack or null;
 
     } // lib.optionalAttrs (__contentAddressed) {
       inherit __contentAddressed;
