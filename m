From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tezos-lmdb: remove at 7.4
Date: Thu, 09 Sep 2021 19:34:00 +0000
Message-ID: <137217.patch.4e442e5844b9@nixpkgs.nixlore.dev>
In-Reply-To: <137217@nixpkgs.nixlore.dev>
References: <137217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137217/commits/4e442e5844b9a9585bc1f48fe92c759f8f9d55d5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tezos/lmdb.nix | 51 -------------------
 pkgs/top-level/ocaml-packages.nix             |  1 -
 2 files changed, 52 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/tezos/lmdb.nix

diff --git a/pkgs/development/ocaml-modules/tezos/lmdb.nix b/pkgs/development/ocaml-modules/tezos/lmdb.nix
deleted file mode 100644
index 960b2532c378..000000000000
--- a/pkgs/development/ocaml-modules/tezos/lmdb.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, fetchFromGitLab
-, pkg-config
-, buildDunePackage
-, lmdb
-, rresult
-, cstruct
-, alcotest
-}:
-
-buildDunePackage rec {
-  pname = "tezos-lmdb";
-  version = "7.4";
-  src = fetchFromGitLab {
-    owner = "tezos";
-    repo = "tezos";
-    rev = "v${version}";
-    sha256 = "18q02j74aa8mxv233kvyb62xbhjngzpgppp6kgr4m53d7a78wgsm";
-  };
-
-  useDune2 = true;
-
-  preBuild = ''
-    rm dune
-    rm -rf src
-    rm -rf docs
-    ls vendors | grep -v ocaml-lmdb |xargs rm -rf
-  '';
-
-  buildInputs = [
-    pkg-config
-  ];
-
-  propagatedBuildInputs = [
-    rresult
-    lmdb
-  ];
-
-  checkInputs = [
-    cstruct
-    alcotest
-  ];
-
-  doCheck = false;
-
-  meta = {
-    description = "Legacy Tezos OCaml binding to LMDB (Consider ocaml-lmdb instead)";
-    license = lib.licenses.isc;
-    maintainers = [ lib.maintainers.ulrikstrid ];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f2f9c912ffcd..198b3042e84c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1252,7 +1252,6 @@ let
     tezos-crypto = callPackage ../development/ocaml-modules/tezos/crypto.nix { };
     tezos-error-monad = callPackage ../development/ocaml-modules/tezos/error-monad.nix { };
     tezos-event-logging = callPackage ../development/ocaml-modules/tezos/event-logging.nix { };
-    tezos-lmdb = callPackage ../development/ocaml-modules/tezos/lmdb.nix { };
     tezos-lwt-result-stdlib = callPackage ../development/ocaml-modules/tezos/lwt-result-stdlib.nix { };
     tezos-micheline = callPackage ../development/ocaml-modules/tezos/micheline.nix { };
     tezos-p2p-services = callPackage ../development/ocaml-modules/tezos/p2p-services.nix { };
