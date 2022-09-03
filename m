From: "Caleb Maclennan" <caleb@alerque.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sile: Enable on Darwin my skipping self-check
Date: Sat, 03 Sep 2022 11:00:20 +0000
Message-ID: <189582.patch.8321f17a7c3e@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582/commits/8321f17a7c3eb58a439b73c092ca4dc5607aeb71
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <christoph.neidahl@gmail.com>
---
 pkgs/tools/typesetting/sile/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
index e883ac46005a..51f7ccc7b8cc 100644
--- a/pkgs/tools/typesetting/sile/default.nix
+++ b/pkgs/tools/typesetting/sile/default.nix
@@ -91,7 +91,21 @@ stdenv.mkDerivation rec {
     ];
   };
 
-  doCheck = true;
+  # The upstream make check target runs a self check. This works fine on most
+  # platforms, but on Darwin the install-name embedded inside the dynamic
+  # library is not usable because it references the final install target
+  # location of another resource rather than the local build directory. Running
+  # the check after build will not viable because the build dir gets blown away
+  # but the TMPDIR hack below. Patching the binary is not viable because of
+  # Makefile shenanigans that cause a loop. See discussion in:
+  # https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1237143968
+  #
+  # preCheck = ''
+  #   # libtexpdf.0.dylib has its final path as install name, patch it to the pre-installation path for tests
+  #   install_name_tool -change $out/lib/libtexpdf.0.dylib $PWD/libtexpdf/.libs/libtexpdf.0.dylib justenoughlibtexpdf.so
+  # '';
+  #
+  doCheck = !stdenv.isDarwin;
 
   enableParallelBuilding = true;
 
@@ -106,7 +120,6 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "doc" "man" "dev" ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A typesetting system";
     longDescription = ''
       SILE is a typesetting system; its job is to produce beautiful
