From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] relpipe: bash completion
Date: Mon, 08 Jun 2020 05:38:15 +0000
Message-ID: <89787.patch.3c6f53b168fb@nixpkgs.nixlore.dev>
In-Reply-To: <89787@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787/commits/3c6f53b168fb2dbfc145f7080ed5cffe60c3b9af
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/relpipe/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
index 299e523e792c..55d68dcdf889 100644
--- a/pkgs/tools/text/relpipe/default.nix
+++ b/pkgs/tools/text/relpipe/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchhg, cmake, pkgconfig, symlinkJoin,
+{ lib, stdenv, fetchhg, cmake, pkgconfig, installShellFiles, symlinkJoin,
   xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:
 # Build instructions: https://relational-pipes.globalcode.info/v_0/release-v0.16.xhtml
 # Things not yet done: bash completion
@@ -15,10 +15,16 @@ let
       };
 
       buildInputs = deps;
-      nativeBuildInputs = [ cmake pkgconfig ];
+      nativeBuildInputs = [ cmake pkgconfig installShellFiles ];
 
       cmakeFlags = [ "-DPROJECT_VERSION=${version}" ];
 
+      postInstall = ''
+        if [[ -f $src/bash-completion.sh ]]; then
+          installShellCompletion --bash --name ${pname}.completion.bash $src/bash-completion.sh
+        fi
+      '';
+
       meta = {
         maintainers = [ stdenv.lib.maintainers.MostAwesomeDude ];
         homepage = https://relational-pipes.globalcode.info/;
