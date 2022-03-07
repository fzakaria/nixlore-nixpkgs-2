From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkrev: tkcvs 8.2.1 -> tkrev 9.4.1
Date: Mon, 07 Mar 2022 14:07:06 +0000
Message-ID: <163154.patch.9770d4a09fc0@nixpkgs.nixlore.dev>
In-Reply-To: <163154@nixpkgs.nixlore.dev>
References: <163154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163154/commits/9770d4a09fc086d9fe04bcbdf9b4a30437f22dd2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package has been renamed.
---
 .../version-management/tkcvs/default.nix      | 28 -----------------
 .../version-management/tkrev/default.nix      | 31 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 33 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/version-management/tkcvs/default.nix
 create mode 100644 pkgs/applications/version-management/tkrev/default.nix

diff --git a/pkgs/applications/version-management/tkcvs/default.nix b/pkgs/applications/version-management/tkcvs/default.nix
deleted file mode 100644
index 36e9154571be..000000000000
--- a/pkgs/applications/version-management/tkcvs/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchurl, tcl, tk }:
-
-stdenv.mkDerivation rec {
-  pname = "tkcvs";
-  version = "8.2.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/tkcvs/tkcvs_${lib.replaceStrings ["."] ["_"] version}.tar.gz";
-    sha256 = "0kvj6rcx1153wq0n1lmd8imbrki6xy5wxghwzlb9i15l65sclg3i";
-  };
-
-  buildInputs = [ tcl tk ];
-
-  patchPhase = ''
-    sed -e 's@exec wish@exec ${tk}/bin/wish@' -i tkcvs/tkcvs.tcl tkdiff/tkdiff
-  '';
-
-  installPhase = ''
-    ./doinstall.tcl $out
-  '';
-
-  meta = {
-    homepage = "https://tkcvs.sourceforge.io";
-    description = "TCL/TK GUI for cvs and subversion";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/version-management/tkrev/default.nix b/pkgs/applications/version-management/tkrev/default.nix
new file mode 100644
index 000000000000..66c1aa4d0e12
--- /dev/null
+++ b/pkgs/applications/version-management/tkrev/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchurl, tcl, tk }:
+
+stdenv.mkDerivation rec {
+  pname = "tkrev";
+  version = "9.4.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/tkcvs/tkrev_${version}.tar.gz";
+    sha256 = "sha256-WHDZPShEB9Q+Bjbb37mogJLUZk2GuWoO8bz+Zydc7i4=";
+  };
+
+  buildInputs = [ tcl tk ];
+
+  patchPhase = ''
+    for file in tkrev/tkrev.tcl tkdiff/tkdiff; do
+        substituteInPlace "$file" \
+            --replace "exec wish" "exec ${tk}/bin/wish"
+    done
+  '';
+
+  installPhase = ''
+    ./doinstall.tcl $out
+  '';
+
+  meta = {
+    homepage = "https://tkcvs.sourceforge.io";
+    description = "TCL/TK GUI for cvs and subversion";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 02bc197f92ad..12410366c12f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1195,6 +1195,7 @@ mapAliases ({
   thunderbird-bin-68 = thunderbird-68;
   timescale-prometheus = promscale; # Added 2020-09-29
   timetable = throw "timetable has been removed, as the upstream project has been abandoned"; # Added 2021-09-05
+  tkcvs = tkrev; # Added 2022-03-07
   togglesg-download = throw "togglesg-download was removed 2021-04-30 as it's unmaintained"; # Added 2021-04-30
   tomboy = throw "tomboy is not actively developed anymore and was removed."; # Added 2022-01-27
   tomcat7 = throw "tomcat7 has been removed from nixpkgs as it has reached end of life."; # Added 2021-06-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 590582487eb0..aa75c1f0d44e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29309,7 +29309,7 @@ with pkgs;
 
   tixati = callPackage ../applications/networking/p2p/tixati { };
 
-  tkcvs = callPackage ../applications/version-management/tkcvs { };
+  tkrev = callPackage ../applications/version-management/tkrev { };
 
   tla = callPackage ../applications/version-management/arch { };
 
