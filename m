From: "Andrew Brooks" <andrew.brooks@flightaware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcltls: 1.6.7 -> 1.7.21
Date: Fri, 21 May 2021 23:03:12 +0000
Message-ID: <123942.patch.eb1a7074eefb@nixpkgs.nixlore.dev>
In-Reply-To: <123942@nixpkgs.nixlore.dev>
References: <123942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123942/commits/eb1a7074eefba8e50c55dc44c92437a0babcc268
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade tcltls and use new tcl-lang.org homepage.
This version no longer needs to be built against openssl_1_0_2.
---
 pkgs/development/libraries/tcltls/default.nix | 9 +++++----
 pkgs/top-level/all-packages.nix               | 4 +---
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/tcltls/default.nix b/pkgs/development/libraries/tcltls/default.nix
index 3fac78724ea2..6b671c4569c4 100644
--- a/pkgs/development/libraries/tcltls/default.nix
+++ b/pkgs/development/libraries/tcltls/default.nix
@@ -2,11 +2,11 @@
 
 tcl.mkTclDerivation rec {
   pname = "tcltls";
-  version = "1.6.7";
+  version = "1.7.21";
 
   src = fetchurl {
-    url = "mirror://sourceforge/tls/tls${version}-src.tar.gz";
-    sha256 = "1f53sfcnrridjl5ayrq1xrqkahs8khf8c3d0m2brndbhahzdw6ai";
+    url = "https://core.tcl-lang.org/tcltls/uv/tcltls-${version}.tar.gz";
+    sha256 = "0xf1rfsnn4k9j1bd2a1p8ir0xr4a3phgr9lcgbazh4084l2y8sl0";
   };
 
   buildInputs = [ openssl ];
@@ -16,8 +16,9 @@ tcl.mkTclDerivation rec {
   ];
 
   meta = {
-    homepage = "http://tls.sourceforge.net/";
+    homepage = "https://core.tcl-lang.org/tcltls/index";
     description = "An OpenSSL / RSA-bsafe Tcl extension";
+    maintainers = [ lib.maintainers.agbrooks ];
     license = lib.licenses.tcltk;
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b21fdc61281d..48ddc789533a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18080,9 +18080,7 @@ in
 
   tcllib = callPackage ../development/libraries/tcllib { };
 
-  tcltls = callPackage ../development/libraries/tcltls {
-    openssl = openssl_1_0_2;
-  };
+  tcltls = callPackage ../development/libraries/tcltls { };
 
   tclx = callPackage ../development/libraries/tclx { };
 
