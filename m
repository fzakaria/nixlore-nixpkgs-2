From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quarto: allow overriding Python and R
Date: Mon, 15 May 2023 20:29:30 +0000
Message-ID: <232090.patch.c3e920b7e39c@nixpkgs.nixlore.dev>
In-Reply-To: <232090@nixpkgs.nixlore.dev>
References: <232090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232090/commits/c3e920b7e39cb5da92922af73c9a6172fc461805
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quarto/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index a0f7eeb06ff8..845c73ca0942 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -11,6 +11,10 @@
 , makeWrapper
 , python3
 , extraPythonPackages ? ps: with ps; []
+
+# Allow overriding the Python and R used by Quarto
+, QUARTO_PYTHON ? "${python3.withPackages (ps: with ps; [ jupyter ipython ] ++ (extraPythonPackages ps))}/bin/python3"
+, QUARTO_R ? "${rWrapper.override { packages = [ rPackages.rmarkdown ] ++ extraRPackages; }}/bin/R"
 }:
 
 stdenv.mkDerivation rec {
@@ -44,8 +48,8 @@ stdenv.mkDerivation rec {
       --prefix QUARTO_PANDOC : ${pandoc}/bin/pandoc \
       --prefix QUARTO_ESBUILD : ${esbuild}/bin/esbuild \
       --prefix QUARTO_DART_SASS : ${nodePackages.sass}/bin/sass \
-      --prefix QUARTO_R : ${rWrapper.override { packages = [ rPackages.rmarkdown ] ++ extraRPackages; }}/bin/R \
-      --prefix QUARTO_PYTHON : ${python3.withPackages (ps: with ps; [ jupyter ipython ] ++ (extraPythonPackages ps))}/bin/python3
+      --prefix QUARTO_R : ${lib.escapeShellArg QUARTO_R} \
+      --prefix QUARTO_PYTHON : ${lib.escapeShellArg QUARTO_PYTHON}
   '';
 
   installPhase = ''
@@ -58,7 +62,7 @@ stdenv.mkDerivation rec {
       mv bin/* $out/bin
       mv share/* $out/share
 
-      runHook preInstall
+      runHook postInstall
   '';
 
   meta = with lib; {
