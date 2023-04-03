From: "twesterhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] halide: disable all performance tests because they are unreliable
Date: Mon, 03 Apr 2023 12:55:25 +0000
Message-ID: <224473.patch.b3983fc1594e@nixpkgs.nixlore.dev>
In-Reply-To: <224473@nixpkgs.nixlore.dev>
References: <224473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224473/commits/b3983fc1594e7b68e46009dc75e2e041eb047f46
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/halide/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
index 6a329c55656f..4b91443d2363 100644
--- a/pkgs/development/compilers/halide/default.nix
+++ b/pkgs/development/compilers/halide/default.nix
@@ -25,12 +25,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-te9Yn/rmA0YSulnxXL/y5d8PFphjQPgZUDWHNn7oqMg=";
   };
 
-  cmakeFlags = [ "-DWARNINGS_AS_ERRORS=OFF" "-DWITH_PYTHON_BINDINGS=OFF" "-DTARGET_WEBASSEMBLY=OFF" ];
+  cmakeFlags = [
+    "-DWARNINGS_AS_ERRORS=OFF"
+    "-DWITH_PYTHON_BINDINGS=OFF"
+    "-DTARGET_WEBASSEMBLY=OFF"
+    # Disable performance tests since they may fail on busy machines
+    "-DWITH_TEST_PERFORMANCE=OFF"
+  ];
 
-  postPatch = ''
-    substituteInPlace test/performance/CMakeLists.txt \
-      --replace 'memcpy.cpp' '# memcpy.cpp'
-  '';
   doCheck = true;
 
   # Note: only openblas and not atlas part of this Nix expression
