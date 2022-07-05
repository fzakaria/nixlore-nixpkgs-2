From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.hxd: 0.3.1 -> 0.3.2
Date: Tue, 05 Jul 2022 13:37:00 +0000
Message-ID: <180237.patch.f7b56d9cafd6@nixpkgs.nixlore.dev>
In-Reply-To: <180237@nixpkgs.nixlore.dev>
References: <180237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180237/commits/f7b56d9cafd6d5f1008a4b7343fd0a3919122d27
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dinosaure/hxd/releases/tag/v0.3.2
---
 .../development/ocaml-modules/hxd/default.nix | 19 ++++++-------------
 pkgs/top-level/ocaml-packages.nix             |  4 +++-
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/ocaml-modules/hxd/default.nix b/pkgs/development/ocaml-modules/hxd/default.nix
index 7840bb4ff19a..54ce87de99ee 100644
--- a/pkgs/development/ocaml-modules/hxd/default.nix
+++ b/pkgs/development/ocaml-modules/hxd/default.nix
@@ -1,26 +1,19 @@
 { lib, buildDunePackage, fetchurl
-, ocaml, dune-configurator, cmdliner
-, lwt, withLwt ? lib.versionAtLeast ocaml.version "4.07"
+, dune-configurator, cmdliner
+, lwt, withLwt ? true
 }:
 
 buildDunePackage rec {
   pname = "hxd";
-  version = "0.3.1";
+  version = "0.3.2";
 
-  useDune2 = true;
-
-  minimumOCamlVersion = "4.06";
+  minimalOCamlVersion = "4.08";
 
   src = fetchurl {
-    url = "https://github.com/dinosaure/hxd/releases/download/v${version}/hxd-v${version}.tbz";
-    sha256 = "1c226c91e17cd329dec0c287bfd20f36302aa533069ff9c6ced32721f96b29bc";
+    url = "https://github.com/dinosaure/hxd/releases/download/v${version}/hxd-${version}.tbz";
+    sha256 = "a00290abb8538e79b32ddc22ed9b301b9806bc4c03eb1e5105b14af47dabec9f";
   };
 
-  # ignore yes stderr output due to trapped SIGPIPE
-  postPatch = ''
-    sed -i 's|yes ".\+"|& 2> /dev/null|' test/*.t
-  '';
-
   propagatedBuildInputs = lib.optional withLwt lwt;
 
   buildInputs = [
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d05abaddcfa8..f746d22fd616 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -519,7 +519,9 @@ let
 
     hpack = callPackage ../development/ocaml-modules/hpack { };
 
-    hxd = callPackage ../development/ocaml-modules/hxd { };
+    hxd = callPackage ../development/ocaml-modules/hxd {
+      cmdliner = cmdliner_1_1;
+    };
 
     imagelib = callPackage ../development/ocaml-modules/imagelib { };
 
