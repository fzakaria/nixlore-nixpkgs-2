From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.hxd: 0.2.0 -> 0.3.1
Date: Sun, 07 Mar 2021 12:18:24 +0000
Message-ID: <115326.patch.95bbeedede7c@nixpkgs.nixlore.dev>
In-Reply-To: <115326@nixpkgs.nixlore.dev>
References: <115326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115326/commits/95bbeedede7c8ce4765641478c5ba321d1ed8633
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.duff: fix tests for hxd >= 0.3.0 by applying patch from
                    https://github.com/mirage/duff/pull/9
---
 .../ocaml-modules/duff/default.nix            | 10 +++++++-
 .../development/ocaml-modules/hxd/default.nix | 23 ++++++++++---------
 2 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/duff/default.nix b/pkgs/development/ocaml-modules/duff/default.nix
index 64a32d179d5b..83c47a3cb731 100644
--- a/pkgs/development/ocaml-modules/duff/default.nix
+++ b/pkgs/development/ocaml-modules/duff/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage
+{ lib, fetchurl, buildDunePackage, fetchpatch
 , stdlib-shims, bigarray-compat, fmt
 , alcotest, hxd, crowbar, bigstringaf
 }:
@@ -14,6 +14,14 @@ buildDunePackage rec {
     sha256 = "1lb67yxk93ifj94p1i3swjbnj5xy8j6xzs72bwvq6cffx5xykznm";
   };
 
+  patches = [
+    # compatibility with hxd >= 0.3.0
+    (fetchpatch {
+      url = "https://github.com/mirage/duff/commit/da0737975aaca313ee4ad9f1e46db1e969672a5b.patch";
+      sha256 = "0qbqzfn2rv867fjcd607cjbnvrfh8fzxlp9mn5r7jx5v83l0zjjq";
+    })
+  ];
+
   propagatedBuildInputs = [ stdlib-shims bigarray-compat fmt ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/hxd/default.nix b/pkgs/development/ocaml-modules/hxd/default.nix
index 1d677ac1a2ef..ad4211f32aeb 100644
--- a/pkgs/development/ocaml-modules/hxd/default.nix
+++ b/pkgs/development/ocaml-modules/hxd/default.nix
@@ -1,11 +1,11 @@
 { lib, buildDunePackage, fetchurl
-, dune-configurator, cmdliner, angstrom
-, rresult, stdlib-shims, fmt, fpath
+, dune-configurator, cmdliner
+, withLwt ? true, lwt
 }:
 
 buildDunePackage rec {
   pname = "hxd";
-  version = "0.2.0";
+  version = "0.3.1";
 
   useDune2 = true;
 
@@ -13,24 +13,25 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/dinosaure/hxd/releases/download/v${version}/hxd-v${version}.tbz";
-    sha256 = "1lyfrq058cc9x0c0hzsf3hv3ys0h8mxkwin9lldidlnj10izqf1l";
+    sha256 = "1c226c91e17cd329dec0c287bfd20f36302aa533069ff9c6ced32721f96b29bc";
   };
 
+  # ignore yes stderr output due to trapped SIGPIPE
+  postPatch = ''
+    sed -i 's|yes ".\+"|& 2> /dev/null|' test/*.t
+  '';
+
   nativeBuildInputs = [
     dune-configurator
   ];
 
+  propagatedBuildInputs = lib.optional withLwt lwt;
+
   buildInputs = [
     cmdliner
-    angstrom
-    rresult
-    fmt
-    fpath
   ];
 
-  propagatedBuildInputs = [
-    stdlib-shims
-  ];
+  doCheck = true;
 
   meta = with lib; {
     description = "Hexdump in OCaml";
