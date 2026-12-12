From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] polymake: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:28 +0000
Message-ID: <601557.patch.d9e7d6df0480@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/d9e7d6df04808aca52fa9f91088584ae1663eba7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polymake/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/polymake/package.nix b/pkgs/by-name/po/polymake/package.nix
index 12406b6fde07..c0cbb99c606d 100644
--- a/pkgs/by-name/po/polymake/package.nix
+++ b/pkgs/by-name/po/polymake/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   gmp,
   mpfr,
   flint,
@@ -36,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-MOCo+JATz3qaRO2Q2y9pxJvxgQUGZMfmvbhhxhCxvbk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     ninja
@@ -44,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the host-agent scripts in share/polymake/resources
     perl
     gmp
     mpfr
@@ -67,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-mongoc=${mongoc}"
+    "--with-singular=${singular}"
   ];
 
   ninjaFlags = [
