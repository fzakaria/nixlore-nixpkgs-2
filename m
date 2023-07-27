From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgudev: fix cross failing to build checks
Date: Thu, 27 Jul 2023 16:40:05 +0000
Message-ID: <245761.patch.6e9e74cd88f4@nixpkgs.nixlore.dev>
In-Reply-To: <245761@nixpkgs.nixlore.dev>
References: <245761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245761/commits/6e9e74cd88f4af53c87c474befe0ed023e6227c4
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `doCheck` is still forced off for cross[1], `checkInputs` do not
get added to `buildInputs`. Prior to this change libgudev still tries to
build the tests and fails because it can't find `umockdev`.

Forcing tests off when `doCheck` is forcibly turns off fixes the build.

[1] https://github.com/NixOS/nixpkgs/blob/bdddb46f4b058465ad53134d4a118671f9956662/pkgs/stdenv/generic/make-derivation.nix#L171
---
 pkgs/development/libraries/libgudev/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
index 845caf57caa9..af4fca350ba0 100644
--- a/pkgs/development/libraries/libgudev/default.nix
+++ b/pkgs/development/libraries/libgudev/default.nix
@@ -9,7 +9,6 @@
 , gnome
 , vala
 , gobject-introspection
-, fetchpatch
 , glibcLocales
 , umockdev
 }:
@@ -46,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     umockdev
   ];
 
+  mesonFlags = [
+    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
+  ];
+
   doCheck = true;
 
   passthru = {
