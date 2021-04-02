From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.decompress-1-2: remove at 1.2.0
Date: Fri, 02 Apr 2021 12:04:50 +0000
Message-ID: <118314.patch.94c82b61c84b@nixpkgs.nixlore.dev>
In-Reply-To: <118314@nixpkgs.nixlore.dev>
References: <118314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118314/commits/94c82b61c84bd6db481e3596818a981b280db925
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With imagelib updated there remains no user of this in nixpkgs.
---
 .../ocaml-modules/decompress/1.2.nix          | 28 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 30 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/decompress/1.2.nix

diff --git a/pkgs/development/ocaml-modules/decompress/1.2.nix b/pkgs/development/ocaml-modules/decompress/1.2.nix
deleted file mode 100644
index e81202ea58fd..000000000000
--- a/pkgs/development/ocaml-modules/decompress/1.2.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, fetchurl, buildDunePackage
-, checkseum, bigarray-compat, optint
-}:
-
-buildDunePackage rec {
-  version = "1.2.0";
-  pname = "decompress";
-
-  minimumOCamlVersion = "4.07";
-
-  useDune2 = true;
-
-  src = fetchurl {
-    url = "https://github.com/mirage/decompress/releases/download/v${version}/decompress-v${version}.tbz";
-    sha256 = "1c3sq9a6kpzl0pj3gmg7w18ssjjl70yv0r3l7qjprcncjx23v62i";
-  };
-
-  propagatedBuildInputs = [ optint bigarray-compat checkseum ];
-  # required hxd version is not available in nixpkgs
-  doCheck = false;
-
-  meta = {
-    description = "Pure OCaml implementation of Zlib";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.vbgl ];
-    homepage = "https://github.com/mirage/decompress";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 6b7d59b6fc94..396423a339a3 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -238,8 +238,6 @@ let
 
     decompress =  callPackage ../development/ocaml-modules/decompress { };
 
-    decompress-1-2 = callPackage ../development/ocaml-modules/decompress/1.2.nix { };
-
     diet =  callPackage ../development/ocaml-modules/diet { };
 
     digestif =  callPackage ../development/ocaml-modules/digestif { };
