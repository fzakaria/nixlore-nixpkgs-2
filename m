From: "Maxim Avanov" <maxim.avanov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ATS2: add support for Darwin platform (GCC toolchain)
Date: Mon, 01 Jun 2020 02:40:59 +0000
Message-ID: <89283.patch.35bb5cc75b18@nixpkgs.nixlore.dev>
In-Reply-To: <89283@nixpkgs.nixlore.dev>
References: <89283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89283/commits/35bb5cc75b189d2d3ecd965cdcd71b2edfa2986c
X-GitHub-Login: avanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 ++++++
 pkgs/development/compilers/ats2/default.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix             |  4 +++-
 3 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e9d5e811149f..0705d9cfcba2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -950,6 +950,12 @@
     githubId = 354741;
     name = "Austin Butler";
   };
+  avanov = {
+    email = "maxim.avanov@gmail.com";
+    github = "avanov";
+    githubId = 601955;
+    name = "Maxim Avanov";
+  };
   avaq = {
     email = "nixpkgs@account.avaq.it";
     github = "avaq";
diff --git a/pkgs/development/compilers/ats2/default.nix b/pkgs/development/compilers/ats2/default.nix
index c75600b5341a..19e07fa7ad45 100644
--- a/pkgs/development/compilers/ats2/default.nix
+++ b/pkgs/development/compilers/ats2/default.nix
@@ -3,11 +3,11 @@
 , withContrib ? true }:
 
 let
-  versionPkg = "0.4.1" ;
+  versionPkg = "0.4.2" ;
 
   contrib = fetchurl {
     url = "mirror://sourceforge/ats2-lang/ATS2-Postiats-contrib-${versionPkg}.tgz";
-    sha256 = "184m4hz2xszhcfc6w9fw9qibhmcvgjmikwfwkb345xypr59jm93d";
+    sha256 = "19ykjacq1cx04z981p3dd2qr9mb6ps18lp2b4bd24dhspc25yj4v";
   };
 
   postInstallContrib = lib.optionalString withContrib
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/ats2-lang/ATS2-Postiats-gmp-${version}.tgz";
-    sha256 = "0c4nqp6yzmpj0mcpg7ibmwyqi8hjw3sza8myvy4nzq3fa6wldy5l";
+    sha256 = "100vgrninbshq3rs57psl9aqi2bphrjfbizmmrjhs5yzh0a4zikk";
   };
 
   buildInputs = [ gmp ];
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     description = "Functional programming language with dependent types";
     homepage    = "http://www.ats-lang.org";
     license     = licenses.gpl3Plus;
-    platforms   = platforms.linux;
-    maintainers = with maintainers; [ thoughtpolice ttuegel bbarker ];
+    platforms   = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ thoughtpolice ttuegel bbarker avanov ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9fe3a786b2d..6db5279b9ee5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10127,7 +10127,9 @@ in
   aspectj = callPackage ../development/compilers/aspectj { };
 
   ats = callPackage ../development/compilers/ats { };
-  ats2 = callPackage ../development/compilers/ats2 { };
+  ats2 = callPackage ../development/compilers/ats2 {
+    stdenv = if stdenv.isDarwin then gccStdenv else stdenv;
+  };
 
   avra = callPackage ../development/compilers/avra { };
 
