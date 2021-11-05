From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchurl -> curl -> coreutils: override autoreconfHook
Date: Fri, 05 Nov 2021 13:42:45 +0000
Message-ID: <144747.patch.3a7898036b21@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747/commits/3a7898036b21c896bdedc0815dda50ebecc3889a
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids infinite recursion when using config.replaceStdenv
---
 pkgs/top-level/all-packages.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e7804ac563b..485c5fc39784 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -842,13 +842,35 @@ with pkgs;
         openssl = buildPackages.openssl.override {
           fetchurl = stdenv.fetchurlBoot;
           buildPackages = {
-            coreutils = buildPackages.coreutils.override {
+            coreutils = buildPackages.coreutils.override rec {
               fetchurl = stdenv.fetchurlBoot;
               inherit perl;
               xz = buildPackages.xz.override { fetchurl = stdenv.fetchurlBoot; };
               gmp = null;
               aclSupport = false;
               attrSupport = false;
+              autoreconfHook = buildPackages.autoreconfHook.override rec {
+                autoconf = buildPackages.autoconf.override {
+                  fetchurl = stdenv.fetchurlBoot;
+                  m4 = buildPackages.gnum4.override { fetchurl = stdenv.fetchurlBoot; };
+                  inherit perl;
+                };
+                automake = buildPackages.automake.override {
+                  fetchurl = stdenv.fetchurlBoot;
+                  inherit autoconf perl;
+                };
+                libtool = buildPackages.libtool_1_5.override {
+                  fetchurl = stdenv.fetchurlBoot;
+                  inherit perl;
+                  m4 = buildPackages.m4.override { fetchurl = stdenv.fetchurlBoot; };
+                };
+                gettext = buildPackages.gettext.override {
+                  fetchurl = stdenv.fetchurlBoot;
+                  xz = buildPackages.xz.override { fetchurl = stdenv.fetchurlBoot; };
+                  libiconv = null;
+                };
+              };
+              texinfo = null;
             };
             inherit perl;
           };
