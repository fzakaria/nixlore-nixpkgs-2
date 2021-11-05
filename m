From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fetchurl: simpler fix for inifinite recursion
Date: Fri, 05 Nov 2021 13:42:47 +0000
Message-ID: <144747.patch.8ac0372402ba@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747/commits/8ac0372402bad90f196878d8a7b0f3e58c72ed6d
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any dependency update on autoconf, automake, libtool or gettext breaks
the bootstrapping of fetchurl with replaceStdenv. This patchs removes
autoconfHook and avoid automake when building coreutils.
---
 pkgs/top-level/all-packages.nix | 28 +++++-----------------------
 1 file changed, 5 insertions(+), 23 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94d41dd1d746..c144cbca5685 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -842,36 +842,18 @@ with pkgs;
         openssl = buildPackages.openssl.override {
           fetchurl = stdenv.fetchurlBoot;
           buildPackages = {
-            coreutils = buildPackages.coreutils.override rec {
+            coreutils = (buildPackages.coreutils.override rec {
               fetchurl = stdenv.fetchurlBoot;
               inherit perl;
               xz = buildPackages.xz.override { fetchurl = stdenv.fetchurlBoot; };
               gmp = null;
               aclSupport = false;
               attrSupport = false;
-              autoreconfHook = buildPackages.autoreconfHook.override rec {
-                autoconf = buildPackages.autoconf.override {
-                  fetchurl = stdenv.fetchurlBoot;
-                  m4 = buildPackages.gnum4.override { fetchurl = stdenv.fetchurlBoot; };
-                  inherit perl;
-                };
-                automake = buildPackages.automake.override {
-                  fetchurl = stdenv.fetchurlBoot;
-                  inherit autoconf perl;
-                };
-                libtool = buildPackages.libtool_1_5.override {
-                  fetchurl = stdenv.fetchurlBoot;
-                  inherit perl;
-                  m4 = buildPackages.m4.override { fetchurl = stdenv.fetchurlBoot; };
-                };
-                gettext = buildPackages.gettext.override {
-                  fetchurl = stdenv.fetchurlBoot;
-                  xz = buildPackages.xz.override { fetchurl = stdenv.fetchurlBoot; };
-                  libiconv = null;
-                };
-              };
+              autoreconfHook = null;
               texinfo = null;
-            };
+            }).overrideAttrs (_: {
+              preBuild = "touch Makefile.in"; # avoid automake
+            });
             inherit perl;
           };
           inherit perl;
