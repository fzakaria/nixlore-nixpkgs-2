From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] iasl: replace with acpica-tools
Date: Tue, 27 Oct 2020 05:51:31 +0000
Message-ID: <101821.patch.891166199917@nixpkgs.nixlore.dev>
In-Reply-To: <101821@nixpkgs.nixlore.dev>
References: <101821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101821/commits/891166199917704bee61905353e2b2dd672bea0a
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are basically the same package, built from the same source, they
just happen to build different targets.

The closure size difference (~1-2MB) doesn't seem to make up for the
added maintenance cost of having two packages.
---
 pkgs/development/compilers/iasl/default.nix | 30 ---------------------
 pkgs/tools/system/acpica-tools/default.nix  |  1 +
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  2 --
 4 files changed, 2 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/compilers/iasl/default.nix

diff --git a/pkgs/development/compilers/iasl/default.nix b/pkgs/development/compilers/iasl/default.nix
deleted file mode 100644
index d68fba1d624c..000000000000
--- a/pkgs/development/compilers/iasl/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{stdenv, fetchurl, fetchpatch, bison, flex}:
-
-stdenv.mkDerivation rec {
-  pname = "iasl";
-  version = "20200110";
-
-  src = fetchurl {
-    url = "https://acpica.org/sites/acpica/files/acpica-unix-${version}.tar.gz";
-    sha256 = "1cb6aa6acrixmdzvj9vv4qs9lmlsbkd27pjlz14i1kq1x3xn0gwx";
-  };
-
-  NIX_CFLAGS_COMPILE = "-O3";
-
-  buildFlags = [ "iasl" ];
-
-  buildInputs = [ bison flex ];
-
-  installPhase =
-    ''
-      install -d $out/bin
-      install generate/unix/bin*/iasl $out/bin
-    '';
-
-  meta = {
-    description = "Intel ACPI Compiler";
-    homepage = "http://www.acpica.org/";
-    license = stdenv.lib.licenses.iasl;
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
index 7bfd6f64e66d..aff10629ed8c 100644
--- a/pkgs/tools/system/acpica-tools/default.nix
+++ b/pkgs/tools/system/acpica-tools/default.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
     "acpiexec"
     "acpihelp"
     "acpixtract"
+    "iasl"
   ];
 
   nativeBuildInputs = [ bison flex ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9187b127c93d..1b3da57f06f8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -215,6 +215,7 @@ mapAliases ({
   hicolor_icon_theme = hicolor-icon-theme; # added 2018-02-25
   htmlTidy = html-tidy;  # added 2014-12-06
   iana_etc = iana-etc;  # added 2017-03-08
+  iasl = acpica-tools;  # added 2020-10-27
   icedtea8_web = adoptopenjdk-icedtea-web; # added 2019-08-21
   icedtea_web = adoptopenjdk-icedtea-web; # added 2019-08-21
   idea = jetbrains; # added 2017-04-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6984ee0a757b..5bd18f962cf6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4696,8 +4696,6 @@ in
 
   i-score = libsForQt514.callPackage ../applications/audio/i-score { };
 
-  iasl = callPackage ../development/compilers/iasl { };
-
   iannix = libsForQt514.callPackage ../applications/audio/iannix { };
 
   jamulus = libsForQt5.callPackage ../applications/audio/jamulus { };
