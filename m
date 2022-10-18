From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.buildOcaml: remove
Date: Tue, 18 Oct 2022 11:34:25 +0000
Message-ID: <196578.patch.63aacce5fe68@nixpkgs.nixlore.dev>
In-Reply-To: <196578@nixpkgs.nixlore.dev>
References: <196578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196578/commits/63aacce5fe686b31b2f41b70c9ec81cd54c5f203
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/default.nix | 36 ----------------------------
 pkgs/top-level/ocaml-packages.nix    |  2 --
 2 files changed, 38 deletions(-)
 delete mode 100644 pkgs/build-support/ocaml/default.nix

diff --git a/pkgs/build-support/ocaml/default.nix b/pkgs/build-support/ocaml/default.nix
deleted file mode 100644
index 38029e8a4800..000000000000
--- a/pkgs/build-support/ocaml/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, writeText, ocaml, findlib, ocamlbuild, camlp4 }:
-
-{ pname ? args.name, version, nativeBuildInputs ? [],
-  createFindlibDestdir ?  true,
-  dontStrip ? true,
-  minimumSupportedOcamlVersion ? null,
-  hasSharedObjects ? false,
-  setupHook ? null,
-  meta ? {}, ...
-}@args:
-let
-  defaultMeta = {
-    platforms = ocaml.meta.platforms or [];
-  };
-in
-  assert minimumSupportedOcamlVersion != null ->
-          lib.versionOlder minimumSupportedOcamlVersion ocaml.version;
-
-stdenv.mkDerivation (args // {
-  name = "ocaml-${pname}-${version}";
-
-  nativeBuildInputs = [ ocaml findlib ocamlbuild camlp4 ] ++ nativeBuildInputs;
-
-  strictDeps = true;
-
-  setupHook = if setupHook == null && hasSharedObjects
-  then writeText "setupHook.sh" ''
-    export CAML_LD_LIBRARY_PATH="''${CAML_LD_LIBRARY_PATH-}''${CAML_LD_LIBRARY_PATH:+:}''$1/lib/ocaml/${ocaml.version}/site-lib/${pname}/"
-    ''
-  else setupHook;
-
-  inherit createFindlibDestdir;
-  inherit dontStrip;
-
-  meta = defaultMeta // meta;
-})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index e61b8e348e31..946bc3afe509 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -10,8 +10,6 @@ let
 
     # Libs
 
-    buildOcaml = callPackage ../build-support/ocaml { };
-
     buildOasisPackage = callPackage ../build-support/ocaml/oasis.nix { };
 
     buildDunePackage = callPackage ../build-support/ocaml/dune.nix {};
