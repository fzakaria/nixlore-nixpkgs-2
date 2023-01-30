From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Mon, 30 Jan 2023 07:07:09 +0000
Message-ID: <208446.c1408095097@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1408095097
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a typo in `propagatedBuildInputs`, and you have to patch cmake to install in the right directory. The following edits resolved the issues for me:

```
diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
index 6c2d056a9dd..7a55f3d4c54 100644
--- a/pkgs/development/libraries/xgboost/default.nix
+++ b/pkgs/development/libraries/xgboost/default.nix
@@ -39,16 +39,12 @@ stdenv.mkDerivation rec {
     cudaPackages.autoAddOpenGLRunpathHook
   ] ++ lib.optionals rLibrary [
     R
-    rPackages.data_table
-    rPackages.jsonlite
-    rPackages.Matrix
   ];
 
   buildInputs = [ gtest ] ++ lib.optional cudaSupport cudaPackages.cudatoolkit
     ++ lib.optional ncclSupport cudaPackages.nccl;
 
-  propogatedBuildInputs = lib.optionals rLibrary [
-    R
+  propagatedBuildInputs = lib.optionals rLibrary [
     rPackages.data_table
     rPackages.jsonlite
     rPackages.Matrix
@@ -60,6 +56,11 @@ stdenv.mkDerivation rec {
     ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ]
     ++ lib.optionals rLibrary [ "-DR_LIB=ON" ];
 
+  preConfigure = ''
+    substituteInPlace cmake/RPackageInstall.cmake.in --replace "CMD INSTALL" "CMD INSTALL -l $out/library"
+    export R_LIBS_SITE="$R_LIBS_SITE''${R_LIBS_SITE:+:}$out/library"
+  '';
+
   # tests are expected to fail if rLibrary is enabled
   inherit doCheck;
