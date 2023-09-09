From: "Johannes Emerich" <johannes@emerich.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weasyprint: restore overriding of fontconfig file
Date: Sat, 09 Sep 2023 13:25:01 +0000
Message-ID: <254239.patch.b4f34aaacc11@nixpkgs.nixlore.dev>
In-Reply-To: <254239@nixpkgs.nixlore.dev>
References: <254239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254239/commits/b4f34aaacc11ac07ee4c24ba18924773134a6f6d
X-GitHub-Login: knuton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds on the fix for Darwin from
https://github.com/NixOS/nixpkgs/pull/207348, but letting the variable
be configurable in each environment. This avoids needing to specialize
and rebuild the derivation just to alter the fontconfig.
---
 pkgs/development/python-modules/weasyprint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index a3b175041070..1209df8042b7 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -79,9 +79,9 @@ buildPythonPackage rec {
 
   FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
 
-  # Fontconfig error: Cannot load default config file: No such file: (null)
+  # Set env variable explicitly for Darwin, but allow overriding when invoking directly
   makeWrapperArgs = [
-    "--set FONTCONFIG_FILE ${FONTCONFIG_FILE}"
+    "--set-default FONTCONFIG_FILE ${FONTCONFIG_FILE}"
   ];
 
   postPatch = ''
