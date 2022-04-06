From: "Elias Naur" <mail@eliasnaur.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygo: 0.16.0 -> 0.23.0
Date: Wed, 06 Apr 2022 16:49:15 +0000
Message-ID: <167556.patch.35b7d7636aa5@nixpkgs.nixlore.dev>
In-Reply-To: <167556@nixpkgs.nixlore.dev>
References: <167556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167556/commits/35b7d7636aa5e25054d7bf97abb4cde7b06ec598
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notable changes:
- Add -isystem to libclang includes.
- nixpkgs-fmt TinyGo default.nix file.
- Upgrade to LLVM 14.
---
 .../compilers/tinygo/clang-env.patch          | 46 ++++++++++++++++
 pkgs/development/compilers/tinygo/default.nix | 54 +++++++++++++------
 pkgs/development/compilers/tinygo/go.mod      | 16 +++---
 pkgs/development/compilers/tinygo/main.go     |  4 ++
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 100 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/compilers/tinygo/clang-env.patch

diff --git a/pkgs/development/compilers/tinygo/clang-env.patch b/pkgs/development/compilers/tinygo/clang-env.patch
new file mode 100644
index 000000000000..046e448dc842
--- /dev/null
+++ b/pkgs/development/compilers/tinygo/clang-env.patch
@@ -0,0 +1,46 @@
+diff --git builder/builtins.go builder/builtins.go
+index 479b541d..4e697d1e 100644
+--- builder/builtins.go
++++ builder/builtins.go
+@@ -164,7 +164,7 @@ var aeabiBuiltins = []string{
+ var CompilerRT = Library{
+ 	name: "compiler-rt",
+ 	cflags: func(target, headerPath string) []string {
+-		return []string{"-Werror", "-Wall", "-std=c11", "-nostdlibinc"}
++		return []string{"-Werror", "-Wall", "-std=c11", "-isystem", "@libclang_inc@"}
+ 	},
+ 	sourceDir: func() string {
+ 		llvmDir := filepath.Join(goenv.Get("TINYGOROOT"), "llvm-project/compiler-rt/lib/builtins")
+diff --git builder/picolibc.go builder/picolibc.go
+index f1b061ae..dd1aa3fe 100644
+--- builder/picolibc.go
++++ builder/picolibc.go
+@@ -27,7 +27,7 @@ var Picolibc = Library{
+ 			"-D_COMPILING_NEWLIB",
+ 			"-DHAVE_ALIAS_ATTRIBUTE",
+ 			"-DTINY_STDIO",
+-			"-nostdlibinc",
++			"-isystem", "@libclang_inc@",
+ 			"-isystem", picolibcDir + "/include",
+ 			"-I" + picolibcDir + "/tinystdio",
+ 			"-I" + headerPath,
+diff --git compileopts/config.go compileopts/config.go
+index b30e653e..22a95d71 100644
+--- compileopts/config.go
++++ compileopts/config.go
+@@ -288,6 +288,7 @@ func (c *Config) CFlags() []string {
+ 		path, _ := c.LibcPath("picolibc")
+ 		cflags = append(cflags,
+ 			"--sysroot="+path,
++			"-isystem", "@libclang_inc@",
+ 			"-isystem", filepath.Join(path, "include"), // necessary for Xtensa
+ 			"-isystem", filepath.Join(picolibcDir, "include"),
+ 			"-isystem", filepath.Join(picolibcDir, "tinystdio"),
+@@ -297,7 +298,6 @@ func (c *Config) CFlags() []string {
+ 		path, _ := c.LibcPath("musl")
+ 		arch := MuslArchitecture(c.Triple())
+ 		cflags = append(cflags,
+-			"-nostdlibinc",
+ 			"-isystem", filepath.Join(path, "include"),
+ 			"-isystem", filepath.Join(root, "lib", "musl", "arch", arch),
+ 			"-isystem", filepath.Join(root, "lib", "musl", "include"),
diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
index 935260dbcab9..4fabeeecb37c 100644
--- a/pkgs/development/compilers/tinygo/default.nix
+++ b/pkgs/development/compilers/tinygo/default.nix
@@ -1,47 +1,69 @@
-{ lib, buildGoModule, fetchFromGitHub, llvm, clang-unwrapped, lld, avrgcc
-, avrdude, openocd, gcc-arm-embedded, makeWrapper, fetchurl }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, llvm
+, clang-unwrapped
+, lld
+, lldb
+, libffi
+, avrgcc
+, avrdude
+, openocd
+, gcc-arm-embedded
+, gdb
+, makeWrapper
+, fetchurl
+, substituteAll
+}:
 
-let main = ./main.go;
-    gomod = ./go.mod;
+let
+  main = ./main.go;
+  gomod = ./go.mod;
+  llvm-major = lib.versions.major llvm.version;
+  clang-envpatch = substituteAll {
+    src = ./clang-env.patch;
+    libclang_inc = "${clang-unwrapped.lib}/lib/clang/${clang-unwrapped.version}/include";
+  };
 in
 buildGoModule rec {
   pname = "tinygo";
-  version = "0.16.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "tinygo-org";
     repo = "tinygo";
     rev = "v${version}";
-    sha256 = "063aszbsnr0myq56kms1slmrfs7m4nmg0zgh2p66lxdsifrfly7j";
+    sha256 = "YgQGAQJw9Xyw5BF2d9uZTQHfjHsu2evZGo4RV9DtStE=";
     fetchSubmodules = true;
   };
 
   overrideModAttrs = (_: {
-      patches = [];
-      preBuild = ''
+    patches = [ ];
+    preBuild = ''
       rm -rf *
       cp ${main} main.go
       cp ${gomod} go.mod
       chmod +w go.mod
-      '';
+    '';
   });
 
   preBuild = "cp ${gomod} go.mod";
 
   postBuild = "make gen-device";
 
-  vendorSha256 = "12k2gin0v7aqz5543m12yhifc0xsz26qyqra5l4c68xizvzcvkxb";
+  vendorSha256 = "55NKFqtLvyx9Fn9aQlXKdVh6ZuoYLgovYTnL5T8q1F0=";
 
   doCheck = false;
 
   prePatch = ''
-    sed -i s/', "-nostdlibinc"'// builder/builtins.go
-    sed -i s/'"-nostdlibinc", '// compileopts/config.go builder/picolibc.go
+    patch -p0 < ${clang-envpatch}
   '';
 
+  tags = [ "llvm14" ];
+
   subPackages = [ "." ];
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ llvm clang-unwrapped ];
+  buildInputs = [ llvm clang-unwrapped libffi ];
   propagatedBuildInputs = [ lld avrgcc avrdude openocd gcc-arm-embedded ];
 
   postInstall = ''
@@ -50,8 +72,10 @@ buildGoModule rec {
     wrapProgram $out/bin/tinygo --prefix "TINYGOROOT" : "$out/share/tinygo" \
       --prefix "PATH" : "$out/libexec/tinygo"
     mkdir -p $out/libexec/tinygo
-    ln -s ${clang-unwrapped}/bin/clang $out/libexec/tinygo/clang-10
-    ln -s ${lld}/bin/lld $out/libexec/tinygo/ld.lld-10
+    ln -s ${clang-unwrapped}/bin/clang $out/libexec/tinygo/clang-${llvm-major}
+    ln -s ${lld}/bin/lld $out/libexec/tinygo/ld.lld-${llvm-major}
+    ln -s ${lldb}/bin/lldb $out/libexec/tinygo/lldb-${llvm-major}
+    ln -s ${gdb}/bin/gdb $out/libexec/tinygo/gdb-multiarch
     ln -sf $out/bin $out/share/tinygo
   '';
 
diff --git a/pkgs/development/compilers/tinygo/go.mod b/pkgs/development/compilers/tinygo/go.mod
index bab259ae48d2..50a146b56f75 100644
--- a/pkgs/development/compilers/tinygo/go.mod
+++ b/pkgs/development/compilers/tinygo/go.mod
@@ -1,14 +1,18 @@
 module github.com/tinygo-org/tinygo
 
-go 1.11
+go 1.15
 
 require (
+	github.com/aykevl/go-wasm v0.0.2-0.20211119014117-0761b1ddcd1a
 	github.com/blakesmith/ar v0.0.0-20150311145944-8bd4349a67f2
-	github.com/chromedp/cdproto v0.0.0-20200709115526-d1f6fc58448b
-	github.com/chromedp/chromedp v0.5.4-0.20200303084119-2bb39134ab9e
+	github.com/gofrs/flock v0.8.1
 	github.com/google/shlex v0.0.0-20181106134648-c34317bd91bf
 	github.com/marcinbor85/gohex v0.0.0-20200531091804-343a4b548892
-	go.bug.st/serial v1.0.0
-	golang.org/x/tools v0.0.0-20200216192241-b320d3a0f5a2
-	tinygo.org/x/go-llvm v0.0.0-20201104183921-570e7a6841d9
+	github.com/mattn/go-colorable v0.1.8
+	go.bug.st/serial v1.1.3
+	golang.org/x/sys v0.0.0-20220114195835-da31bd327af9 // indirect
+	golang.org/x/tools v0.1.6-0.20210813165731-45389f592fe9
+	google.golang.org/appengine v1.6.7
+	gopkg.in/yaml.v2 v2.4.0 // indirect
+	tinygo.org/x/go-llvm v0.0.0-20220420140351-512c94c1e71f
 )
diff --git a/pkgs/development/compilers/tinygo/main.go b/pkgs/development/compilers/tinygo/main.go
index 050cf8afe39f..48e7574ef50a 100644
--- a/pkgs/development/compilers/tinygo/main.go
+++ b/pkgs/development/compilers/tinygo/main.go
@@ -3,10 +3,14 @@ package main
 import (
 	"fmt"
 
+	_ "github.com/aykevl/go-wasm"
 	_ "github.com/blakesmith/ar"
+	_ "github.com/gofrs/flock"
 	_ "github.com/google/shlex"
 	_ "github.com/marcinbor85/gohex"
+	_ "github.com/mattn/go-colorable"
 	_ "go.bug.st/serial"
+	_ "go.bug.st/serial/enumerator"
 	_ "golang.org/x/tools/go/ast/astutil"
 	_ "golang.org/x/tools/go/ssa"
 	_ "google.golang.org/appengine"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e665d0bdc23d..f1bc89d7e903 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13879,7 +13879,7 @@ with pkgs;
   tinycc = callPackage ../development/compilers/tinycc { };
 
   tinygo = callPackage ../development/compilers/tinygo {
-    inherit (llvmPackages_10) llvm clang-unwrapped lld;
+    inherit (llvmPackages_14) llvm clang-unwrapped lld;
     avrgcc = pkgsCross.avr.buildPackages.gcc;
   };
 
