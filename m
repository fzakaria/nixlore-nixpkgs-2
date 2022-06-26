From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: 4.15.5 -> 4.16.2
Date: Sun, 26 Jun 2022 22:08:35 +0000
Message-ID: <179258.patch.411637463b5c@nixpkgs.nixlore.dev>
In-Reply-To: <179258@nixpkgs.nixlore.dev>
References: <179258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179258/commits/411637463b5cea90743414d86fd610506013827f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.samba.org/samba/history/samba-4.16.0.html
https://www.samba.org/samba/history/samba-4.16.1.html
https://www.samba.org/samba/history/samba-4.16.2.html
---
 pkgs/servers/samba/4.x.nix                                   | 5 +++--
 ...uild-find-pre-built-heimdal-build-tools-in-case-of-.patch | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index d32a545069de..d0e2a0268fc8 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -45,11 +45,11 @@ with lib;
 
 stdenv.mkDerivation rec {
   pname = "samba";
-  version = "4.15.5";
+  version = "4.16.2";
 
   src = fetchurl {
     url = "mirror://samba/pub/samba/stable/${pname}-${version}.tar.gz";
-    sha256 = "sha256-aRFeM4MZN7pRUb4CR5QxR3Za7OZYunQ/RHQWcq1o0X8=";
+    hash = "sha256-oLegbVs/0TjMe0lOAQrQtS49X6aEk6RGGaf5Z0Z/hZw=";
   };
 
   outputs = [ "out" "dev" "man" ];
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
     bison
     flex
     perl
+    perl.pkgs.JSON
     perl.pkgs.ParseYapp
     libxslt
     buildPackages.stdenv.cc
diff --git a/pkgs/servers/samba/build-find-pre-built-heimdal-build-tools-in-case-of-.patch b/pkgs/servers/samba/build-find-pre-built-heimdal-build-tools-in-case-of-.patch
index ff264fe1c0af..607dc80e8468 100644
--- a/pkgs/servers/samba/build-find-pre-built-heimdal-build-tools-in-case-of-.patch
+++ b/pkgs/servers/samba/build-find-pre-built-heimdal-build-tools-in-case-of-.patch
@@ -49,7 +49,7 @@ index 1c7801f705e..edcab15a88e 100644
 @@ -6,3 +6,14 @@ if not conf.env['BISON']:
 
  conf.define('USING_EMBEDDED_HEIMDAL', 1)
- conf.RECURSE('source4/heimdal_build')
+ conf.RECURSE('third_party/heimdal_build')
 +
 +def check_system_heimdal_binary(name):
 +    if conf.LIB_MAY_BE_BUNDLED(name):
