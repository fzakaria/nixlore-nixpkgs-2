From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/79] nixos-nspawn: refactor python setup
Date: Tue, 05 Oct 2021 19:47:11 +0000
Message-ID: <140669.patch.2f081850bfb9@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/2f081850bfb9682eb99f8059ed97c81925a3e569
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Simplify shebangs
* Fix `python3`-inclusion on `nix-shell`-shebang
* Don't `flake8` the code on build.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/virtualization/nixos-nspawn/default.nix    | 11 ++---------
 .../tools/virtualization/nixos-nspawn/nixos-nspawn.py |  4 +++-
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/virtualization/nixos-nspawn/default.nix b/pkgs/tools/virtualization/nixos-nspawn/default.nix
index e9575b011599..4d782f7f3122 100644
--- a/pkgs/tools/virtualization/nixos-nspawn/default.nix
+++ b/pkgs/tools/virtualization/nixos-nspawn/default.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ python3 python3.pkgs.wrapPython ];
 
   postPatch = ''
-    sed -i -e '1,2d' ./nixos-nspawn.py
-    sed -i -e '1s;^;#!${python3}/bin/python3;' ./nixos-nspawn.py
+    # remove nix-shell shebang
+    sed -i -e '1,3d' ./nixos-nspawn.py
 
     substituteInPlace ./nixos-nspawn.py \
       --replace "@eval@" "${./eval-container.nix}"
@@ -22,13 +22,6 @@ stdenv.mkDerivation rec {
 
   passthru.tests = { inherit (nixosTests) containers-next-imperative; };
 
-  doCheck = true;
-  checkInputs = [ python3.pkgs.flake8 ];
-  checkPhase = ''
-    flake8 ./nixos-nspawn.py --max-line-length 130 \
-      --ignore E722,W503
-  '';
-
   installPhase = ''
     buildPythonPath "${python3.pkgs.rich}"
     install -Dm0755 ./nixos-nspawn.py $out/bin/nixos-nspawn
diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
index 28fb25ccf66c..5fc9338b3131 100755
--- a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
+++ b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
@@ -1,5 +1,7 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -p python3 -i python3 python3Packages.rich
+#!nix-shell -i python3 -p "python3.withPackages(ps: with ps; [ rich ])"
+
+#!/usr/bin/env python3
 
 from argparse import ArgumentParser
 from configparser import ConfigParser, Interpolation
