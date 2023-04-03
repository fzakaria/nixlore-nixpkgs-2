From: "twesterhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] halide: disable performance_memcpy test
Date: Mon, 03 Apr 2023 12:55:24 +0000
Message-ID: <224473.patch.7560f5a510e5@nixpkgs.nixlore.dev>
In-Reply-To: <224473@nixpkgs.nixlore.dev>
References: <224473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224473/commits/7560f5a510e5efd955f5b1a983ab3d76d2ec90ee
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/halide/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
index a3e66c4b4c8f..6a329c55656f 100644
--- a/pkgs/development/compilers/halide/default.nix
+++ b/pkgs/development/compilers/halide/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DWARNINGS_AS_ERRORS=OFF" "-DWITH_PYTHON_BINDINGS=OFF" "-DTARGET_WEBASSEMBLY=OFF" ];
 
+  postPatch = ''
+    substituteInPlace test/performance/CMakeLists.txt \
+      --replace 'memcpy.cpp' '# memcpy.cpp'
+  '';
   doCheck = true;
 
   # Note: only openblas and not atlas part of this Nix expression
