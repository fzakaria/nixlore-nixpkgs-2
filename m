From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook_sgml_dtd_{3,4}1: factor out into a common subexpression
Date: Fri, 14 Oct 2022 03:27:46 +0000
Message-ID: <195898.patch.2f18da8cb818@nixpkgs.nixlore.dev>
In-Reply-To: <195898@nixpkgs.nixlore.dev>
References: <195898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195898/commits/2f18da8cb81854908d3201877a96a9202dbdd310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add meta.description, meta.license and fetch ISOEnts from Internet Archive to ensure stable contents.
---
 .../sgml+xml/schemas/sgml-dtd/docbook/3.1.nix | 35 ++------------
 .../sgml+xml/schemas/sgml-dtd/docbook/4.1.nix | 35 ++------------
 .../schemas/sgml-dtd/docbook/common.nix       | 48 +++++++++++++++++++
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix

diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix
index b1db3638682b..5711407c1532 100644
--- a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix
+++ b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix
@@ -1,37 +1,12 @@
-{ lib, stdenv, fetchurl, unzip }:
+{ fetchurl
+, callPackage
+}:
 
-let
+callPackage ./common.nix {
+  version = "3.1";
 
   src = fetchurl {
     url = "http://www.oasis-open.org/docbook/sgml/3.1/docbk31.zip";
     sha256 = "0f25ch7bywwhdxb1qa0hl28mgq1blqdap3rxzamm585rf4kis9i0";
   };
-
-  isoents = fetchurl {
-    url = "http://www.oasis-open.org/cover/ISOEnts.zip";
-    sha256 = "1clrkaqnvc1ja4lj8blr0rdlphngkcda3snm7b9jzvcn76d3br6w";
-  };
-
-in
-
-stdenv.mkDerivation {
-  name = "docbook-sgml-3.1";
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase =
-    ''
-      o=$out/sgml/dtd/docbook-3.1
-      mkdir -p $o
-      cd $o
-      unzip ${src}
-      unzip ${isoents}
-      sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
-    '';
-
-  meta = {
-    platforms = lib.platforms.unix;
-  };
 }
diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
index 85d7ab167964..78cc0f006955 100644
--- a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
+++ b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
@@ -1,37 +1,12 @@
-{ lib, stdenv, fetchurl, unzip }:
+{ fetchurl
+, callPackage
+}:
 
-let
+callPackage ./common.nix {
+  version = "4.1";
 
   src = fetchurl {
     url = "http://www.oasis-open.org/docbook/sgml/4.1/docbk41.zip";
     sha256 = "04b3gp4zkh9c5g9kvnywdkdfkcqx3kjc04j4mpkr4xk7lgqgrany";
   };
-
-  isoents = fetchurl {
-    url = "http://www.oasis-open.org/cover/ISOEnts.zip";
-    sha256 = "1clrkaqnvc1ja4lj8blr0rdlphngkcda3snm7b9jzvcn76d3br6w";
-  };
-
-in
-
-stdenv.mkDerivation {
-  name = "docbook-sgml-4.1";
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase =
-    ''
-      o=$out/sgml/dtd/docbook-4.1
-      mkdir -p $o
-      cd $o
-      unzip ${src}
-      unzip ${isoents}
-      sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
-    '';
-
-  meta = {
-    platforms = lib.platforms.unix;
-  };
 }
diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix
new file mode 100644
index 000000000000..45a71f4b1ad9
--- /dev/null
+++ b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/common.nix
@@ -0,0 +1,48 @@
+{ stdenv
+, lib
+, fetchurl
+, unzip
+
+, version
+, src
+}:
+
+let
+  isoents = fetchurl {
+    url = "https://web.archive.org/web/20220713122518/http://xml.coverpages.org/ISOEnts.zip";
+    sha256 = "1clrkaqnvc1ja4lj8blr0rdlphngkcda3snm7b9jzvcn76d3br6w";
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "docbook-sgml";
+  inherit version;
+
+  nativeBuildInputs = [
+    unzip
+  ];
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    o=$out/sgml/dtd/docbook-${version}
+    mkdir -p "$o"
+    cd "$o"
+    unzip "${src}"
+    unzip "${isoents}"
+    sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "DTD schemas for SGML variant of DocBook ${version}";
+    license = lib.licenses.free;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
