From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.pprint_20171003: init 20171003
Date: Sun, 06 Jun 2021 01:56:24 +0000
Message-ID: <125894.patch.2c4fa7f30b2f@nixpkgs.nixlore.dev>
In-Reply-To: <125894@nixpkgs.nixlore.dev>
References: <125894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125894/commits/2c4fa7f30b2f4994bd28a32f819cc9f638257fcd
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/pprint/20171003.nix         | 32 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/pprint/20171003.nix

diff --git a/pkgs/development/ocaml-modules/pprint/20171003.nix b/pkgs/development/ocaml-modules/pprint/20171003.nix
new file mode 100644
index 000000000000..1228fd657ad7
--- /dev/null
+++ b/pkgs/development/ocaml-modules/pprint/20171003.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchurl, ocaml, findlib, ocamlbuild, callPackage }:
+
+assert lib.versionAtLeast (lib.getVersion ocaml) "3.12";
+
+let param =
+  if lib.versionAtLeast ocaml.version "4.02"
+  then {
+    version = "20171003";
+    sha256 = "06zwsskri8kaqjdszj9360nf36zvwh886xwf033aija8c9k4w6cx";
+  } else {
+    version = "20140424";
+    sha256 = "0sc9q89dnyarcg24czyhr6ams0ylqvia3745s6rfwd2nldpygsdk";
+}; in
+
+stdenv.mkDerivation {
+  name = "ocaml${ocaml.version}-pprint-${param.version}";
+
+  src = fetchurl {
+    url = "http://gallium.inria.fr/~fpottier/pprint/pprint-${param.version}.tar.gz";
+    inherit (param) sha256;
+  };
+
+  buildInputs = [ ocaml findlib ocamlbuild ];
+
+  createFindlibDestdir = true;
+
+  dontBuild = true;
+  installFlags = [ "-C" "src" ];
+
+  inherit (callPackage ./. { }) meta;
+}
+
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1fba72891300..dc320b54022a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1066,6 +1066,7 @@ let
     pipebang = callPackage ../development/ocaml-modules/pipebang { };
 
     pprint = callPackage ../development/ocaml-modules/pprint { };
+    pprint_20171003 = callPackage ../development/ocaml-modules/pprint/20171003.nix { };
 
     ppx_blob = callPackage ../development/ocaml-modules/ppx_blob { };
 
