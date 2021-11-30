From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ocamlPackages.buildOcamlJane: remove
Date: Tue, 30 Nov 2021 09:25:16 +0000
Message-ID: <147996.patch.0a5d36c80127@nixpkgs.nixlore.dev>
In-Reply-To: <147996@nixpkgs.nixlore.dev>
References: <147996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147996/commits/0a5d36c801278faa09acad4c3aa47c87f1a8eeeb
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../janestreet/buildOcamlJane.nix             | 35 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 37 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix b/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix
deleted file mode 100644
index 13fcdff39239..000000000000
--- a/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ buildOcaml, opaline, js_build_tools, ocaml_oasis, fetchurl } :
-
-{ pname, version ? "113.33.03", buildInputs ? [],
-  hash ? "",
-  minimumSupportedOcamlVersion ? "4.02", ...
-}@args:
-
-buildOcaml (args // {
-  inherit pname version minimumSupportedOcamlVersion;
-  src = fetchurl {
-    url = "https://github.com/janestreet/${pname}/archive/${version}.tar.gz";
-    sha256 = hash;
-  };
-
-  hasSharedObjects = true;
-
-  buildInputs = [ ocaml_oasis js_build_tools opaline ] ++ buildInputs;
-
-  dontAddPrefix = true;
-  dontAddStaticConfigureFlags = true;
-  configurePlatforms = [];
-
-  configurePhase = ''
-    ./configure --prefix $out
-  '';
-
-  buildPhase = ''
-    OCAML_TOPLEVEL_PATH=`ocamlfind query findlib`/.. make
-  '';
-
-  installPhase = ''
-    opaline -prefix $prefix -libdir $OCAMLFIND_DESTDIR ${pname}.install
-  '';
-
-})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9ff8745713fe..110b32f53b74 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1479,8 +1479,6 @@ let
 
     js_build_tools = callPackage ../development/ocaml-modules/janestreet/js-build-tools.nix {};
 
-    buildOcamlJane = callPackage ../development/ocaml-modules/janestreet/buildOcamlJane.nix {};
-
     # Apps / from all-packages
 
     ocamlnat = callPackage  ../development/ocaml-modules/ocamlnat { };
