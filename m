From: "Smaug123" <patrick+github@patrickstevens.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Build julia_17-bin on aarch64-darwin
Date: Sat, 16 Jul 2022 22:29:59 +0000
Message-ID: <181772.patch.85a9a3a00520@nixpkgs.nixlore.dev>
In-Reply-To: <181772@nixpkgs.nixlore.dev>
References: <181772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181772/commits/85a9a3a005208cd1f8c027946ee0aad9914ab652
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.7-bin.nix  | 20 ++++++++++++++++---
 .../0005-nix-Disable-https-tests.patch        | 20 +++++++++++++++++++
 2 files changed, 37 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/compilers/julia/patches/1.7-bin/0005-nix-Disable-https-tests.patch

diff --git a/pkgs/development/compilers/julia/1.7-bin.nix b/pkgs/development/compilers/julia/1.7-bin.nix
index 70c9e6cb1cfc..b1f0d45c1dc8 100644
--- a/pkgs/development/compilers/julia/1.7-bin.nix
+++ b/pkgs/development/compilers/julia/1.7-bin.nix
@@ -1,4 +1,4 @@
-{ autoPatchelfHook, fetchurl, lib, stdenv }:
+{ autoPatchelfHook, fetchurl, lib, stdenv, fixDarwinDylibNames }:
 
 stdenv.mkDerivation rec {
   pname = "julia-bin";
@@ -9,6 +9,15 @@ stdenv.mkDerivation rec {
       url = "https://julialang-s3.julialang.org/bin/linux/x64/${lib.versions.majorMinor version}/julia-${version}-linux-x86_64.tar.gz";
       sha256 = "0ff7ypr76xf99h3dmy1xdnkq2xn432qnzihxs72xrd4j5nhlybwv";
     };
+    # Julia uses Rosetta on aarch64-darwin
+    aarch64-darwin = fetchurl {
+      url = "https://julialang-s3.julialang.org/bin/mac/x64/${lib.versions.majorMinor version}/julia-${version}-mac64.tar.gz";
+      sha256 = "sha256-A2g9tDfNe1TMlfogccUgXwwd/jmt7N4Q4b3rtNJBZJM=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://julialang-s3.julialang.org/bin/mac/x64/${lib.versions.majorMinor version}/julia-${version}-mac64.tar.gz";
+      sha256 = "sha256-A2g9tDfNe1TMlfogccUgXwwd/jmt7N4Q4b3rtNJBZJM=";
+    };
   }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   # Julia’s source files are in different locations for source and binary
@@ -20,6 +29,7 @@ stdenv.mkDerivation rec {
   patches = [
     # Source release Nix patch(es) relevant for binary releases as well.
     ./patches/1.7-bin/0005-nix-Enable-parallel-unit-tests-for-sandbox.patch
+    ./patches/1.7-bin/0005-nix-Disable-https-tests.patch
   ];
   postPatch = ''
     # Revert symlink hack.
@@ -33,7 +43,11 @@ stdenv.mkDerivation rec {
         '@test_skip ca_roots_path() != bundled_ca_roots()'
   '';
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  # Note that fixDarwinDylibNames fails for Darwin because install_name_tool claims "string table not at end" of one
+  # of the dylibs.
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -66,6 +80,6 @@ stdenv.mkDerivation rec {
     # Bundled and linked with various GPL code, although Julia itself is MIT.
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ ninjin raskin ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "aarch64-darwin" ];
   };
 }
diff --git a/pkgs/development/compilers/julia/patches/1.7-bin/0005-nix-Disable-https-tests.patch b/pkgs/development/compilers/julia/patches/1.7-bin/0005-nix-Disable-https-tests.patch
new file mode 100644
index 000000000000..6986ff30dddd
--- /dev/null
+++ b/pkgs/development/compilers/julia/patches/1.7-bin/0005-nix-Disable-https-tests.patch
@@ -0,0 +1,20 @@
+diff --git a/test/download_exec.jl b/test/download_exec.jl
+index 777fb67..a081fa3 100644
+--- a/test/download_exec.jl
++++ b/test/download_exec.jl
+@@ -5,6 +5,7 @@ module TestDownload
+ using Test
+ 
+ mktempdir() do temp_dir
++#= Disable impure tests
+     # Download a file
+     file = joinpath(temp_dir, "ip")
+     @test download("https://httpbin.julialang.org/ip", file) == file
+@@ -22,6 +23,7 @@ mktempdir() do temp_dir
+     missing_file = joinpath(temp_dir, "missing")
+     @test_throws Exception download("https://httpbin.julialang.org/status/404", missing_file)
+     @test !isfile(missing_file)
++=#
+ 
+     # Use a TEST-NET (192.0.2.0/24) address which shouldn't be bound
+     invalid_host_file = joinpath(temp_dir, "invalid_host")
