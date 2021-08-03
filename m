From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chaos-lang: init at 0.2.0
Date: Tue, 03 Aug 2021 09:39:38 +0000
Message-ID: <132525.patch.7880653af648@nixpkgs.nixlore.dev>
In-Reply-To: <132525@nixpkgs.nixlore.dev>
References: <132525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132525/commits/7880653af648eeabc3f50ff68a329d7f9a1e1185
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...rror-unused-result-to-compiler-flags.patch | 47 ++++++++++++
 pkgs/development/compilers/chaos/default.nix  | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 122 insertions(+)
 create mode 100644 pkgs/development/compilers/chaos/0001-add-Wno-error-unused-result-to-compiler-flags.patch
 create mode 100644 pkgs/development/compilers/chaos/default.nix

diff --git a/pkgs/development/compilers/chaos/0001-add-Wno-error-unused-result-to-compiler-flags.patch b/pkgs/development/compilers/chaos/0001-add-Wno-error-unused-result-to-compiler-flags.patch
new file mode 100644
index 000000000000..09912cf57559
--- /dev/null
+++ b/pkgs/development/compilers/chaos/0001-add-Wno-error-unused-result-to-compiler-flags.patch
@@ -0,0 +1,47 @@
+From c314f44241d1d5ddf78b3a226374ecd5a652b243 Mon Sep 17 00:00:00 2001
+From: Lucas Ransan <lucas@ransan.tk>
+Date: Tue, 3 Aug 2021 11:23:35 +0200
+Subject: [PATCH] add -Wno-error=unused-result to compiler flags
+
+---
+ compiler/compiler.c | 9 +++++----
+ 1 file changed, 5 insertions(+), 4 deletions(-)
+
+diff --git a/compiler/compiler.c b/compiler/compiler.c
+index b4a0470..d6f9b84 100644
+--- a/compiler/compiler.c
++++ b/compiler/compiler.c
+@@ -366,7 +366,7 @@ void compile(char *module, enum Phase phase_arg, char *bin_file, char *extra_fla
+     if (extra_flags_count > 0)
+         extra_flags_count--;
+ 
+-    unsigned arg_count = 29 + extra_flags_count;
++    unsigned arg_count = 30 + extra_flags_count;
+ #   if !defined(__clang__)
+     arg_count++;
+ #   endif
+@@ -404,17 +404,18 @@ void compile(char *module, enum Phase phase_arg, char *bin_file, char *extra_fla
+     c_compiler_args[25] = "-L/usr/local/opt/readline/lib";
+     c_compiler_args[26] = "-ldl";
+     c_compiler_args[27] = "-I/usr/local/include/chaos/";
++    c_compiler_args[28] = "-Wno-error=unused-result";
+ 
+     for (unsigned i = 0; i < (extra_flags_count); i++) {
+-        c_compiler_args[28 + i] = extra_flags_arr.arr[i];
++        c_compiler_args[29 + i] = extra_flags_arr.arr[i];
+     }
+ 
+ #   if !defined(__clang__)
+-    c_compiler_args[28 + extra_flags_count] = "-fcompare-debug-second",
++    c_compiler_args[29 + extra_flags_count] = "-fcompare-debug-second",
+ #   endif
+ 
+ #   if defined(_WIN32) || defined(_WIN64) || defined(__CYGWIN__)
+-    c_compiler_args[29 + extra_flags_count] = "-Wl,-stack_size,0x100000000",
++    c_compiler_args[30 + extra_flags_count] = "-Wl,-stack_size,0x100000000",
+ #   endif
+ 
+     c_compiler_args[arg_count - 1] = NULL;
+-- 
+2.32.0
+
diff --git a/pkgs/development/compilers/chaos/default.nix b/pkgs/development/compilers/chaos/default.nix
new file mode 100644
index 000000000000..ef73a27dcb6c
--- /dev/null
+++ b/pkgs/development/compilers/chaos/default.nix
@@ -0,0 +1,73 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, bison
+, flex
+, readline
+, getopt
+}:
+
+stdenv.mkDerivation rec {
+  pname = "chaos";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "chaos-lang";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "ts+kzM+yesCS1JLyMkxT/7hHKpCtYxtwIuhyM2w3frc=";
+  };
+
+  nativeBuildInputs = [
+    bison flex
+  ];
+
+  buildInputs = [
+    readline
+    stdenv.cc
+  ];
+
+  checkInputs = [
+    getopt
+  ];
+
+  postPatch = ''
+    sed -i Makefile \
+        -e 's/\({CHAOS_EXTRA_FLAGS}\)/\1 -Wno-error=unused-result/' \
+        -e 's/rsync -av/cp -r/' \
+        -e "s,/usr/local,$out," \
+        -e '/~\//d'
+    sed -i compiler/compiler.c utilities/messages.c \
+        -e "s,/usr/local,$out,"
+  '';
+
+  patches = [
+    ./0001-add-Wno-error-unused-result-to-compiler-flags.patch
+  ];
+
+  buildFlags = lib.optional stdenv.cc.isClang "clang";
+
+  doCheck = true;
+
+  preCheck = ''
+    patchShebangs tests/*.sh tests/shell/*.sh
+    sed -i tests/interpreter.sh tests/shell/interpreter.sh \
+        -e '/test=/s,chaos,/build/source/chaos,' \
+        -e 's,\.\*\\/chaos,.*/build/source,'
+  '';
+
+  checkTarget = "test";
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  doInstallCheck = true;
+
+  preInstallCheck = ''
+    sed -i tests/compiler.sh \
+        -e "/cout=/s,chaos,$out/bin/chaos,"
+  '';
+
+  installCheckTarget = "test-compiler";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ef3ab8e60e7..fb06ae0c527b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10740,6 +10740,8 @@ in
     stdenv = gccStdenv;
   };
 
+  chaos-lang = callPackage ../development/compilers/chaos { };
+
   chez = callPackage ../development/compilers/chez {
     inherit (darwin) cctools;
   };
