From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: add CUDALink support
Date: Tue, 15 Mar 2022 23:24:55 +0000
Message-ID: <164333.patch.a581d4b3a09e@nixpkgs.nixlore.dev>
In-Reply-To: <164333@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333/commits/a581d4b3a09ee27c3a50dd7a9d1bf4b8c6d7e9dc
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/default.nix      | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index d24cff9e86ce..b30cd82a5294 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -35,9 +35,27 @@
 , xorg
 , zlib
 , lang ? "en"
+, cudaSupport ? false
+, nvidia_x11 ? null
+, cudatoolkit ? null
 }:
 
 let
+  cudaDeps = [
+    cudatoolkit
+    cudatoolkit.lib
+    (nvidia_x11.override { libsOnly = true; })
+  ];
+
+  cudaEnv = buildEnv {
+    name = "mathematica-cuda";
+    paths = cudaDeps;
+    pathsToLink = [ "/bin" "/include" "/lib" ];
+    postBuild = ''
+      ln -s $out/lib $out/lib64
+    '';
+  };
+
   l10n = import ./l10ns.nix {
     inherit lib requireFile lang;
   };
@@ -94,7 +112,7 @@ in stdenv.mkDerivation {
     libXrender
     libXtst
     libxcb
-  ]);
+  ]) ++ lib.optionals cudaSupport cudaDeps;
 
   wrapProgramFlags = [
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gcc-unwrapped.lib zlib ]}"
@@ -103,6 +121,8 @@ in stdenv.mkDerivation {
     "--set USE_WOLFRAM_LD_LIBRARY_PATH 1"
     # Fix xkeyboard config path for Qt
     "--set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"
+  ] ++ lib.optionals cudaSupport [
+    "--set CUDA_PATH ${cudaEnv}"
   ];
 
   unpackPhase = ''
