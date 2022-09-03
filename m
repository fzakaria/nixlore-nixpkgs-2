From: "Caleb Maclennan" <caleb@alerque.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sile: Resume package checking on Darwin
Date: Sat, 03 Sep 2022 11:00:22 +0000
Message-ID: <189582.patch.d4848522fa38@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582/commits/d4848522fa389f16556d11ed6ca82d109d7df2d5
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lua binary wrapper should be fixed now.
---
 pkgs/tools/typesetting/sile/default.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
index 1bcf43433b32..392b95687847 100644
--- a/pkgs/tools/typesetting/sile/default.nix
+++ b/pkgs/tools/typesetting/sile/default.nix
@@ -91,21 +91,17 @@ stdenv.mkDerivation rec {
     ];
   };
 
-  # The upstream make check target runs a self check. This works fine on most
+  # The upstream check target runs a self check. This works fine on most
   # platforms, but on Darwin the install-name embedded inside the dynamic
   # library is not usable because it references the final install target
   # location of another resource rather than the local build directory. Running
   # the check after build will not viable because the build dir gets blown away
-  # but the TMPDIR hack below. Patching the binary is not viable because of
-  # Makefile shenanigans that cause a loop. See discussion in:
-  # https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1237143968
-  #
-  # preCheck = ''
-  #   # libtexpdf.0.dylib has its final path as install name, patch it to the pre-installation path for tests
-  #   install_name_tool -change $out/lib/libtexpdf.0.dylib $PWD/libtexpdf/.libs/libtexpdf.0.dylib justenoughlibtexpdf.so
-  # '';
-  #
-  doCheck = !stdenv.isDarwin;
+  # by the TMPDIR hack below.
+  preCheck = lib.optionalString stdenv.isDarwin ''
+    install_name_tool -change $out/lib/libtexpdf.0.dylib $PWD/libtexpdf/.libs/libtexpdf.0.dylib justenoughlibtexpdf.so
+  '';
+
+  doCheck = true;
 
   enableParallelBuilding = true;
 
