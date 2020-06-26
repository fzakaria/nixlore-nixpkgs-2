From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive.bin.core: split outputs to reduce closure size
Date: Fri, 26 Jun 2020 11:38:50 +0000
Message-ID: <91596.patch.a1aeb2db38d3@nixpkgs.nixlore.dev>
In-Reply-To: <91596@nixpkgs.nixlore.dev>
References: <91596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91596/commits/a1aeb2db38d3fff32b50b0bded26a113e7a4c576
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index c0ae6b8e187b..362c547b7cc8 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -159,6 +159,8 @@ core = stdenv.mkDerivation rec {
 
   installTargets = [ "install" "texlinks" ];
 
+  outputs = [ "out" "lib" "dev" ];
+
   # TODO: perhaps improve texmf.cnf search locations
   postInstall = /* a few texmf-dist files are useful; take the rest from pkgs */ ''
     mv "$out/share/texmf-dist/web2c/texmf.cnf" .
