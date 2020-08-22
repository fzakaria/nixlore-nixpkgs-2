From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pciutils: fixup musl support
Date: Sat, 22 Aug 2020 17:22:00 +0000
Message-ID: <96012.patch.983967cdf414@nixpkgs.nixlore.dev>
In-Reply-To: <96012@nixpkgs.nixlore.dev>
References: <96012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96012/commits/983967cdf414575a69ead8f4b430cda9e04152dd
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/tools/system/pciutils/default.nix | 11 +++++++++--
 pkgs/top-level/static.nix              |  2 ++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
index 4bbe2bdcee0a..cd96cdc7fb8f 100644
--- a/pkgs/tools/system/pciutils/default.nix
+++ b/pkgs/tools/system/pciutils/default.nix
@@ -1,4 +1,11 @@
-{ stdenv, fetchurl, pkgconfig, zlib, kmod, which }:
+{ stdenv
+, fetchurl
+, pkgconfig
+, zlib
+, kmod
+, which
+, shared ? true
+}:
 
 stdenv.mkDerivation rec {
   name = "pciutils-3.7.0"; # with release-date database
@@ -12,7 +19,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ zlib kmod which ];
 
   makeFlags = [
-    "SHARED=yes"
+    "SHARED=${if (shared) then "yes" else "no"}"
     "PREFIX=\${out}"
     "STRIP="
     "HOST=${stdenv.hostPlatform.system}"
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index ca64c4d975cb..87cf9e21f80d 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -268,6 +268,8 @@ in {
     if set ? overrideScope' then set.overrideScope' ocamlStaticAdapter else set
   ) super.ocaml-ng;
 
+  pciutils = super.pciutils.override { shared = false; };
+
   python27 = super.python27.override { static = true; };
   python36 = super.python36.override { static = true; };
   python37 = super.python37.override { static = true; };
