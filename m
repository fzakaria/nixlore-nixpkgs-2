From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobject-introspection: inherit meta in the wrapper
Date: Mon, 21 Nov 2022 17:58:18 +0000
Message-ID: <202222.patch.3fda065c6a11@nixpkgs.nixlore.dev>
In-Reply-To: <202222@nixpkgs.nixlore.dev>
References: <202222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202222/commits/3fda065c6a11665ed9ff27984a565dcd4219c12a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta isn't in drvAttrs because its a "passthru" attribute
---
 pkgs/development/libraries/gobject-introspection/wrapper.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
index 518dda781a64..d59cbe6faffa 100644
--- a/pkgs/development/libraries/gobject-introspection/wrapper.nix
+++ b/pkgs/development/libraries/gobject-introspection/wrapper.nix
@@ -33,6 +33,8 @@ then
   stdenv.mkDerivation
     (builtins.removeAttrs overridenUnwrappedGir.drvAttrs [ "name" ] # so we can get a fresh name generated from the pname
       // {
+
+      inherit (overridenUnwrappedGir) meta;
       pname = "gobject-introspection-wrapped";
       passthru = overridenUnwrappedGir.passthru // {
         unwrapped = overridenUnwrappedGir;
@@ -88,6 +90,7 @@ then
 else
   stdenv.mkDerivation (builtins.removeAttrs overridenUnwrappedGir.drvAttrs [ "name" ] # so we can get a fresh name generated from the pname
     // {
+    inherit (overridenUnwrappedGir) meta;
     pname = "gobject-introspection-wrapped";
     passthru = overridenUnwrappedGir.passthru // {
       unwrapped = overridenUnwrappedGir;
