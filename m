From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] hydra-unstable: 2021-12-17 -> 2022-02-07
Date: Tue, 15 Feb 2022 19:53:04 +0000
Message-ID: <160202.patch.a65a2fd17e36@nixpkgs.nixlore.dev>
In-Reply-To: <160202@nixpkgs.nixlore.dev>
References: <160202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160202/commits/a65a2fd17e369f99deb7344cfef0beead8dddbb4
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra/common.nix  | 21 ++++++++++++-------
 pkgs/development/tools/misc/hydra/default.nix | 15 +++++++++----
 2 files changed, 25 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
index 2c8a525fcad7..9f720bfb53b4 100644
--- a/pkgs/development/tools/misc/hydra/common.nix
+++ b/pkgs/development/tools/misc/hydra/common.nix
@@ -5,6 +5,8 @@
 , makeWrapper
 , autoconf
 , automake
+, cacert
+, glibcLocales
 , libtool
 , unzip
 , pkg-config
@@ -60,19 +62,19 @@ else
     perlDeps = buildEnv {
       name = "hydra-perl-deps";
       paths = with perlPackages; lib.closePropagation [
+        AuthenSASL
         CatalystActionREST
         CatalystAuthenticationStoreDBIxClass
+        CatalystAuthenticationStoreLDAP
         CatalystDevel
-        CatalystDispatchTypeRegex
         CatalystPluginAccessLog
         CatalystPluginAuthorizationRoles
         CatalystPluginCaptcha
         CatalystPluginPrometheusTiny
         CatalystPluginSessionStateCookie
         CatalystPluginSessionStoreFastMmap
-        CatalystPluginSmartURI
         CatalystPluginStackTrace
-        CatalystRuntime
+        CatalystPluginUnicodeEncoding
         CatalystTraitForRequestProxyBase
         CatalystViewDownload
         CatalystViewJSON
@@ -90,8 +92,11 @@ else
         EmailMIME
         EmailSender
         FileSlurper
+        FileWhich
+        git
         IOCompress
         IPCRun
+        IPCRun3
         JSON
         JSONMaybeXS
         JSONXS
@@ -113,15 +118,15 @@ else
         StringCompareConstantTime
         SysHostnameLong
         TermSizeAny
+        TermReadKey
         Test2Harness
+        TestMore
         TestPostgreSQL
         TextDiff
         TextTable
-        XMLSimple
+        UUID4Tiny
         YAML
-        boehmgc
-        git
-        nix
+        XMLSimple
         nix.perl-bindings
       ];
     };
@@ -182,7 +187,9 @@ else
     configureFlags = [ "--with-docbook-xsl=${docbook_xsl}/xml/xsl/docbook" ];
 
     checkInputs = [
+      cacert
       foreman
+      glibcLocales
       python3
       libressl.nc
     ];
diff --git a/pkgs/development/tools/misc/hydra/default.nix b/pkgs/development/tools/misc/hydra/default.nix
index eb55cc5f642e..0abaab552436 100644
--- a/pkgs/development/tools/misc/hydra/default.nix
+++ b/pkgs/development/tools/misc/hydra/default.nix
@@ -1,18 +1,25 @@
-{ fetchFromGitHub, callPackage, nixVersions, nixosTests }:
+{ lib, fetchFromGitHub, nixVersions, callPackage, nixosTests, fetchpatch }:
 
 {
   hydra-unstable = callPackage ./common.nix {
-    version = "2021-12-17";
+    version = "2022-02-07";
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "hydra";
-      rev = "e1e5fafdff63c1e1595d2edb8c9854710211a0d7";
-      sha256 = "sha256-JPkw3heasqX9iWju7BWjKDsyoS+HmLIKM2ibwHq5+Ko=";
+      rev = "517dce285a851efd732affc084c7083aed2e98cd";
+      sha256 = "sha256-abWhd/VLNse3Gz7gcVbFANJLAhHV4nbOKjhVDmq/Zmg=";
     };
     nix = nixVersions.unstable;
 
     tests = {
       basic = nixosTests.hydra.hydra-unstable;
     };
+
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/NixOS/hydra/commit/5ae26aa7604f714dcc73edcb74fe71ddc8957f6c.patch";
+        sha256 = "sha256-wkbWo8SFbT3qwVxwkKQWpQT5Jgb1Bb51yiLTlFdDN/I=";
+      })
+    ];
   };
 }
