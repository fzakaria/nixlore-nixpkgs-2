From: "Antonio Nuno Monteiro" <anmonteiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDunePackage: fix doc installation
Date: Sat, 11 Mar 2023 03:09:47 +0000
Message-ID: <220592.patch.143be39fdf36@nixpkgs.nixlore.dev>
In-Reply-To: <220592@nixpkgs.nixlore.dev>
References: <220592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220592/commits/143be39fdf3621d77cb2324254ea31923b5c7ee1
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default directory where dune expects docs is in
`$out/doc`, but Nix installs it in `$out/share/doc`
---
 pkgs/build-support/ocaml/dune.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index ce3b389b9cee..1ad2d236446a 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -30,7 +30,10 @@ stdenv.mkDerivation ({
   '';
   installPhase = ''
     runHook preInstall
-    dune install --prefix $out --libdir $OCAMLFIND_DESTDIR ${pname}
+    dune install --prefix $out --libdir $OCAMLFIND_DESTDIR ${pname} \
+     ${if lib.versionAtLeast Dune.version "2.9"
+       then "--docdir $out/share/doc"
+       else ""}
     runHook postInstall
   '';
 
