From: =?utf-8?q?Fran=C3=A7ois_Bobot?= <francois.bobot@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [OCaml] tell dune where to install man
Date: Fri, 20 Jan 2023 10:01:09 +0000
Message-ID: <211748.patch.11f1e6fc9afb@nixpkgs.nixlore.dev>
In-Reply-To: <211748@nixpkgs.nixlore.dev>
References: <211748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211748/commits/11f1e6fc9afb3fa8feed793c6a789f2798795e1e
X-GitHub-Login: bobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fixupPhase` move `$out/man` to `$out/share/man`. So the information of their location in the dune-project file is outdated which breaks dependencies on packages ( `(package foo)`).
---
 pkgs/build-support/ocaml/dune.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 1ad2d236446a..81f1010e467c 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation ({
     runHook preInstall
     dune install --prefix $out --libdir $OCAMLFIND_DESTDIR ${pname} \
      ${if lib.versionAtLeast Dune.version "2.9"
-       then "--docdir $out/share/doc"
+       then "--docdir $out/share/doc --man $out/share/man"
        else ""}
     runHook postInstall
   '';
