From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ocamlPackages.camomile: rename to ocamlPackages.camomile_1
Date: Fri, 07 Jul 2023 17:55:18 +0000
Message-ID: <242103.patch.962995452fbb@nixpkgs.nixlore.dev>
In-Reply-To: <242103@nixpkgs.nixlore.dev>
References: <242103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242103/commits/962995452fbbe52da073218f1f863026da3c2172
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/camomile/1.0.2.nix          | 34 +++++++++++++++++++
 .../ocaml-modules/charInfo_width/default.nix  |  4 +--
 .../ocaml-modules/ocaml-gettext/camomile.nix  |  4 +--
 pkgs/development/tools/headache/default.nix   |  2 +-
 pkgs/tools/audio/liquidsoap/full.nix          |  2 +-
 pkgs/tools/typesetting/soupault/default.nix   |  4 +--
 pkgs/top-level/ocaml-packages.nix             |  4 +--
 7 files changed, 44 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/camomile/1.0.2.nix

diff --git a/pkgs/development/ocaml-modules/camomile/1.0.2.nix b/pkgs/development/ocaml-modules/camomile/1.0.2.nix
new file mode 100644
index 000000000000..3809ec30638a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/camomile/1.0.2.nix
@@ -0,0 +1,34 @@
+{ lib, fetchFromGitHub, buildDunePackage, ocaml, cppo }:
+
+buildDunePackage rec {
+  pname = "camomile";
+  version = "1.0.2";
+
+  duneVersion = "2";
+
+  src = fetchFromGitHub {
+    owner = "yoriyuki";
+    repo = pname;
+    rev = version;
+    sha256 = "00i910qjv6bpk0nkafp5fg97isqas0bwjf7m6rz11rsxilpalzad";
+  };
+
+  nativeBuildInputs = [ cppo ];
+
+  configurePhase = ''
+    runHook preConfigure
+    ocaml configure.ml --share $out/share/camomile
+    runHook postConfigure
+  '';
+
+  postInstall = ''
+    echo "version = \"${version}\"" >> $out/lib/ocaml/${ocaml.version}/site-lib/camomile/META
+  '';
+
+  meta = {
+    inherit (src.meta) homepage;
+    maintainers = [ lib.maintainers.vbgl ];
+    license = lib.licenses.lgpl21;
+    description = "A Unicode library for OCaml";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/charInfo_width/default.nix b/pkgs/development/ocaml-modules/charInfo_width/default.nix
index aaf181104548..31842282f160 100644
--- a/pkgs/development/ocaml-modules/charInfo_width/default.nix
+++ b/pkgs/development/ocaml-modules/charInfo_width/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchzip, buildDunePackage, camomile, result }:
+{ lib, fetchzip, buildDunePackage, camomile_1, result }:
 
 buildDunePackage rec {
   pname = "charInfo_width";
@@ -9,7 +9,7 @@ buildDunePackage rec {
     sha256 = "19mnq9a1yr16srqs8n6hddahr4f9d2gbpmld62pvlw1ps7nfrp9w";
   };
 
-  propagatedBuildInputs = [ camomile result ];
+  propagatedBuildInputs = [ camomile_1 result ];
 
   meta = {
     homepage = "https://bitbucket.org/zandoye/charinfo_width/";
diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix b/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
index 1a96c7adfe99..b6ac5de0f33e 100644
--- a/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
+++ b/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
@@ -1,10 +1,10 @@
-{ lib, buildDunePackage, ocaml, ocaml_gettext, camomile, ounit, fileutils }:
+{ lib, buildDunePackage, ocaml, ocaml_gettext, camomile_1, ounit, fileutils }:
 
 buildDunePackage {
   pname = "gettext-camomile";
   inherit (ocaml_gettext) src version;
 
-  propagatedBuildInputs = [ camomile ocaml_gettext ];
+  propagatedBuildInputs = [ camomile_1 ocaml_gettext ];
 
   doCheck = lib.versionAtLeast ocaml.version "4.08";
   checkInputs = [ ounit fileutils ];
diff --git a/pkgs/development/tools/headache/default.nix b/pkgs/development/tools/headache/default.nix
index f156c5950b04..b1122fddd741 100644
--- a/pkgs/development/tools/headache/default.nix
+++ b/pkgs/development/tools/headache/default.nix
@@ -15,7 +15,7 @@ buildDunePackage rec {
 
   duneVersion = "3";
 
-  propagatedBuildInputs = [ camomile ];
+  propagatedBuildInputs = [ camomile_1 ];
 
   meta = with lib; {
     homepage = "https://github.com/frama-c/${pname}";
diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
index 81157c13782e..30074174515e 100644
--- a/pkgs/tools/audio/liquidsoap/full.nix
+++ b/pkgs/tools/audio/liquidsoap/full.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     ocamlPackages.mm
     ocamlPackages.ocaml_pcre
     ocamlPackages.menhir ocamlPackages.menhirLib
-    ocamlPackages.camomile
+    ocamlPackages.camomile_1
     ocamlPackages.ocurl
     ocamlPackages.uri
     ocamlPackages.sedlex
diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
index e2b69cc7b86b..56995e5b3698 100644
--- a/pkgs/tools/typesetting/soupault/default.nix
+++ b/pkgs/tools/typesetting/soupault/default.nix
@@ -25,7 +25,7 @@ ocamlPackages.buildDunePackage {
   };
 
   patches = lib.lists.optional
-    (lib.strings.versionAtLeast "2.0.0" ocamlPackages.camomile.version)
+    (lib.strings.versionAtLeast "2.0.0" ocamlPackages.camomile_1.version)
     (fetchpatch {
       name = "camomile-1_x";
       url = "https://files.baturin.org/software/soupault/soupault-4.7.0-camomile-1.x.patch";
@@ -34,7 +34,7 @@ ocamlPackages.buildDunePackage {
 
   buildInputs = with ocamlPackages; [
     base64
-    camomile
+    camomile_1
     containers
     csv
     digestif
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index cffb020d4684..bab8e0189b85 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -147,9 +147,9 @@ let
 
     camlzip = callPackage ../development/ocaml-modules/camlzip { };
 
-    camomile =
+    camomile_1 =
       if lib.versionOlder "4.02" ocaml.version
-      then callPackage ../development/ocaml-modules/camomile { }
+      then callPackage ../development/ocaml-modules/camomile/1.0.2.nix { }
       else callPackage ../development/ocaml-modules/camomile/0.8.5.nix { };
 
     caqti = callPackage ../development/ocaml-modules/caqti { };
