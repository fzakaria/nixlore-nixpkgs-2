From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vte: add gobject-introspection to build inputs
Date: Thu, 28 Jul 2022 11:07:06 +0000
Message-ID: <183278.patch.8cad580eddac@nixpkgs.nixlore.dev>
In-Reply-To: <183278@nixpkgs.nixlore.dev>
References: <183278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183278/commits/8cad580eddac08e2120479824b99c872dcbcb5cf
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why gobject-introspection needs to be a build
input as well as a native build input, but it does.  It needs to be a
build input even if

	gir_dep = dependency('gobject-introspection-1.0', version: '>= 0.9.0')

in its Meson setup is changed to

	gir_dep = dependency('gobject-introspection-1.0',
	  version: '>= 0.9.0',
	  native: true)
---
 pkgs/development/libraries/vte/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index 8734308af930..89b968b37aae 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     fribidi
+    gobject-introspection
     gnutls
     pcre2
     zlib
