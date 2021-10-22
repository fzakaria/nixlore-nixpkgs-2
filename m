From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Fri, 22 Oct 2021 04:27:19 +0000
Message-ID: <142301.c949277316@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#issuecomment-949277316
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I should've expressed myself more clearly. I get the same error without my patches:
The llvm line is my attempt at fixing the library error :smile:
```diff
diff --git a/pkgs/development/python-modules/argon2_cffi/default.nix b/pkgs/development/python-modules/argon2_cffi/default.nix
index eec01adfebc..75afc3b4769 100644
--- a/pkgs/development/python-modules/argon2_cffi/default.nix
+++ b/pkgs/development/python-modules/argon2_cffi/default.nix
@@ -8,19 +8,31 @@
 , fetchPypi
 , isPy3k
 , lib
+, stdenv
+, llvmPackages_12
 }:
 
 buildPythonPackage rec {
   pname = "argon2_cffi";
-  version = "20.1.0";
+  version = "21.1.0";
 
   src = fetchPypi {
     pname = "argon2-cffi";
     inherit version;
-    sha256 = "0zgr4mnnm0p4i99023safb0qb8cgvl202nly1rvylk2b7qnrn0nq";
+    sha256 = "sha256-9xC2EQPRofaSyj7L0Tc+KKpeVFrGJboGf/L+yhsruHA=";
   };
 
   propagatedBuildInputs = [ cffi six ] ++ lib.optional (!isPy3k) enum34;
+
+  propagatedNativeBuildInputs = [ cffi ];
+
+  buildInputs = [ llvmPackages_12.libclang.lib ];
+
+  # fix cross-compilation
+  patches = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    ./disable-msse2-cross-compiling.patch
+  ];
+
   checkInputs = [ hypothesis pytest wheel ];
   checkPhase = ''
     pytest tests
diff --git a/pkgs/development/python-modules/argon2_cffi/disable-msse2-cross-compiling.patch b/pkgs/development/python-modules/argon2_cffi/disable-msse2-cross-compiling.patch
new file mode 100644
index 00000000000..0da5f82bb91
--- /dev/null
+++ b/pkgs/development/python-modules/argon2_cffi/disable-msse2-cross-compiling.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 6ca2549..09dc941 100644
+--- a/setup.py
++++ b/setup.py
+@@ -311,7 +311,7 @@ class BuildCLibWithCompilerFlags(build_clib):
+             include_dirs = build_info.get("include_dirs")
+             objects = self.compiler.compile(
+                 sources,
+-                extra_preargs=["-msse2"] if optimized and not windows else [],
++                extra_preargs=[],
+                 output_dir=self.build_temp,
+                 macros=macros,
+                 include_dirs=include_dirs,
```
