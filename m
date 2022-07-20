From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cohttp-async: Remove redundant patch that doesn't apply
Date: Wed, 20 Jul 2022 22:05:26 +0000
Message-ID: <182274.patch.a003d6f97107@nixpkgs.nixlore.dev>
In-Reply-To: <182274@nixpkgs.nixlore.dev>
References: <182274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182274/commits/a003d6f971075eee849261d0119a285ec448996e
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cohttp/async.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
index 2ad452ff6e66..dc980ce4ab2a 100644
--- a/pkgs/development/ocaml-modules/cohttp/async.nix
+++ b/pkgs/development/ocaml-modules/cohttp/async.nix
@@ -1,6 +1,4 @@
 { lib
-, fetchpatch
-, fetchurl
 , buildDunePackage
 , ppx_sexp_conv
 , base
@@ -57,13 +55,6 @@ buildDunePackage {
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
