From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_ocamlPackages.apron:_don=E2=80=99t_strip_libraries_?= =?utf-8?q?on_darwin?=
Date: Thu, 28 Sep 2023 05:34:33 +0000
Message-ID: <257766.patch.3b83895e0470@nixpkgs.nixlore.dev>
In-Reply-To: <257766@nixpkgs.nixlore.dev>
References: <257766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257766/commits/3b83895e0470a8b0eed0265c1a059cb0ea9ab4db
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/antoinemine/apron/issues/93

(cherry picked from commit 3dfaa2a965f3ab82ab1f19c543c2917621c0014c)
---
 pkgs/development/ocaml-modules/apron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/apron/default.nix b/pkgs/development/ocaml-modules/apron/default.nix
index edf5ae9a4f33..5ad98224962e 100644
--- a/pkgs/development/ocaml-modules/apron/default.nix
+++ b/pkgs/development/ocaml-modules/apron/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   configurePhase = ''
     runHook preConfigure
-    ./configure -prefix $out
+    ./configure -prefix $out ${lib.optionalString stdenv.isDarwin "-no-strip"}
     mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs
     runHook postConfigure
   '';
