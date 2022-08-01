From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/68] ocamlPackages.cohttp-lwt-unix: update cmdliner Also removed uneccassary path in cohttp-async
Date: Mon, 01 Aug 2022 01:26:15 +0000
Message-ID: <184394.patch.f1c9a62268bd@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/f1c9a62268bdd30e5f607d094aeb370cc49e2128
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/async.nix    | 7 -------
 pkgs/development/ocaml-modules/cohttp/lwt-unix.nix | 4 ++--
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
index 2ad452ff6e66..ca2f28ac96e0 100644
--- a/pkgs/development/ocaml-modules/cohttp/async.nix
+++ b/pkgs/development/ocaml-modules/cohttp/async.nix
@@ -57,13 +57,6 @@ buildDunePackage {
     core
   ];
 
-  # Compatibility with core 0.15.  No longer needed after updating cohttp to 5.0.0.
-  patches = fetchpatch {
-    url = "https://github.com/mirage/ocaml-cohttp/commit/5a7124478ed31c6b1fa6a9a50602c2ec839083b5.patch";
-    sha256 = "0i99rl8604xqwb6d0yzk9ws4dflbn0j4hv2nba2qscbqrrn22rw3";
-  };
-  patchFlags = "-p1 -F3";
-
   meta = cohttp.meta // {
     description = "CoHTTP implementation for the Async concurrency library";
   };
diff --git a/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix b/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
index 2886cac1c7b1..aa73b0e7cc23 100644
--- a/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
+++ b/pkgs/development/ocaml-modules/cohttp/lwt-unix.nix
@@ -1,6 +1,6 @@
 { lib, buildDunePackage, cohttp-lwt
 , conduit-lwt-unix, conduit-lwt, ppx_sexp_conv
-, cmdliner, fmt, logs, magic-mime
+, cmdliner_1_1, fmt, logs, magic-mime
 , ounit
 , cacert
 }:
@@ -9,7 +9,7 @@ buildDunePackage {
   pname = "cohttp-lwt-unix";
   inherit (cohttp-lwt) version src;
 
-  buildInputs = [ cmdliner ppx_sexp_conv ];
+  buildInputs = [ cmdliner_1_1 ppx_sexp_conv ];
 
   propagatedBuildInputs = [
     cohttp-lwt conduit-lwt conduit-lwt-unix fmt logs magic-mime
