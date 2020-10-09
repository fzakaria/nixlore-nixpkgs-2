From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] [dfinity] start customisations
Date: Fri, 09 Oct 2020 13:00:01 +0000
Message-ID: <100082.patch.a8370ad3aedf@nixpkgs.nixlore.dev>
In-Reply-To: <100082@nixpkgs.nixlore.dev>
References: <100082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100082/commits/a8370ad3aedf4e42d39a4f4ca9d75549ce517145
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/10/lldb.nix        | 12 ++++++++++--
 pkgs/development/interpreters/wasmtime/default.nix |  6 +++---
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/10/lldb.nix b/pkgs/development/compilers/llvm/10/lldb.nix
index c728efeb2a9b..6511f377942c 100644
--- a/pkgs/development/compilers/llvm/10/lldb.nix
+++ b/pkgs/development/compilers/llvm/10/lldb.nix
@@ -1,5 +1,6 @@
 { stdenv
-, fetch
+, wasmtime
+, fetchFromGitHub
 , cmake
 , zlib
 , ncurses
@@ -20,7 +21,14 @@ stdenv.mkDerivation (rec {
   pname = "lldb";
   inherit version;
 
-  src = fetch pname "051p5b04y6z3g730rmc2n2v71lipbw7k69riww3a6sl74myfiaq7";
+  src = fetchFromGitHub {
+    owner  = "ggreif";
+    repo   = "llvm-project";
+    rev    = "a3ee0c83fe6027d957fd01e2dfde1db451ff0432";
+    sha256 = "1hw3irivgl7ngg2zv8d2cl8gh360f04hqx650jh6a4y6fkkzg1r6";
+  };
+
+  sourceRoot = "source/${pname}";
 
   patches = [ ./lldb-procfs.patch ];
 
diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index b725c3e6e503..0c905f15cec4 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -7,12 +7,12 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "${pname}";
-    rev = "v${version}";
-    sha256 = "01k1fpk2qp4kv0xr4f0xmrjkr98j5ws48r1aks8l80mffs4ynqfr";
+    rev = "dev";
+    sha256 = "11nwl99n42izsw1r14zf8kirjvdcwqazpi19kxd8j4ih9b5fjsca";
     fetchSubmodules = true;
   };
 
-  cargoSha256 = "0vghcs1nbxlkmw9wfikzb1ndscx7fkmgv5q8dnfcisl05zpkj7si";
+  cargoSha256 = "03f3rjilhg8ky0hns2hy4lzaxhgyr4yxm8id4lycm3qvzpk1mnbn";
 
   nativeBuildInputs = [ python cmake clang ];
   buildInputs = [ llvmPackages.libclang ] ++
