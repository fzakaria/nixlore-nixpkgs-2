From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/35] minimal-bootstrap.nyacc: init at 1.00.2, split from mes
Date: Mon, 24 Apr 2023 05:08:12 +0000
Message-ID: <227914.patch.760ab354879a@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/760ab354879a78636074e1940f9a18fe18278592
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  1 +
 .../linux/minimal-bootstrap/mes/default.nix   | 25 ++++++------
 .../linux/minimal-bootstrap/mes/nyacc.nix     | 39 +++++++++++++++++++
 3 files changed, 51 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index ff24faeb635d..459321cb0da2 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -14,6 +14,7 @@ lib.makeScope newScope (self: with self; {
 
   inherit (callPackage ./stage0-posix { }) kaem m2libc mescc-tools mescc-tools-extra writeTextFile writeText runCommand fetchtarball;
 
+  nyacc = callPackage ./mes/nyacc.nix { };
   mes = callPackage ./mes { };
 
   tinycc-with-mes-libc = callPackage ./tinycc/default.nix { };
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
index d2aabba2736c..f851f77ca0db 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
@@ -8,12 +8,13 @@
 { lib
 , runCommand
 , fetchurl
-, fetchtarball
 , writeText
 , m2libc
 , mescc-tools
+, nyacc
 }:
 let
+  pname = "mes";
   version = "0.24.2";
   ARCH = "x86";
 
@@ -22,20 +23,18 @@ let
     sha256 = "0vp8v88zszh1imm3dvdfi3m8cywshdj7xcrsq4cgmss69s2y1nkx";
   };
 
-  nyaccVersion = "1.00.2";
-  nyaccModules = (fetchtarball {
-    url = "mirror://savannah/nyacc/nyacc-${nyaccVersion}.tar.gz";
-    sha256 = "065ksalfllbdrzl12dz9d9dcxrv97wqxblslngsc6kajvnvlyvpk";
-  }) + "/nyacc-${nyaccVersion}";
-
   config_h = builtins.toFile "config.h" ''
     #undef SYSTEM_LIBC
     #define MES_VERSION "${version}"
   '';
 in
-(runCommand "mes-${version}" {
-  pname = "mes";
-  inherit version;
+runCommand "${pname}-${version}" {
+  inherit pname version;
+
+  passthru = {
+    mesPrefix = "/share/mes-${version}";
+  };
+
   meta = with lib; {
     description = "Scheme interpreter and C compiler for bootstrapping";
     homepage = "https://www.gnu.org/software/mes";
@@ -74,7 +73,7 @@ in
   rm x86_defs.M1
 
   # Remove environment impurities
-  __GUILE_LOAD_PATH="\"''${MES_PREFIX}/mes/module:''${MES_PREFIX}/module:${nyaccModules}/module\""
+  __GUILE_LOAD_PATH="\"''${MES_PREFIX}/mes/module:''${MES_PREFIX}/module:${nyacc.guilePath}\""
   boot0_scm=mes/module/mes/boot-0.scm
   guile_mes=mes/module/mes/guile.mes
   replace --file ''${boot0_scm} --output ''${boot0_scm} --match-on "(getenv \"GUILE_LOAD_PATH\")" --replace-with ''${__GUILE_LOAD_PATH}
@@ -309,6 +308,4 @@ in
 
   # Link everything into new mes executable
   ''${out}/bin/mes-m2 -e main ''${out}/bin/mescc.scm -- --base-address 0x08048000 -L ''${MES_PREFIX}/lib -nostdlib -o ''${out}/bin/mes -L . crt1.o builtins.o cc.o core.o display.o eval-apply.o gc.o globals.o hash.o lib.o math.o mes.o module.o posix.o reader.o stack.o string.o struct.o symbol.o vector.o -lc -lmescc
-'') // {
-  mesPrefix = "/share/mes-${version}";
-}
+''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix
new file mode 100644
index 000000000000..7a196fd5ef99
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix
@@ -0,0 +1,39 @@
+{ lib
+, runCommand
+, fetchurl
+, nyacc
+}:
+let
+  pname = "nyacc";
+  # NYACC is a tightly coupled dependency of mes. This version is known to work
+  # with mes 0.24.2.
+  # https://git.savannah.gnu.org/cgit/mes.git/tree/INSTALL?h=v0.24.2&id=7562330ec746f09b4060d3081e3377fb7083897d#n31
+  version = "1.00.2";
+
+  src = fetchurl {
+    url = "mirror://savannah/nyacc/nyacc-${version}.tar.gz";
+    sha256 = "065ksalfllbdrzl12dz9d9dcxrv97wqxblslngsc6kajvnvlyvpk";
+  };
+in
+runCommand "${pname}-${version}" {
+  inherit pname version;
+
+  passthru.guilePath = "${nyacc}/share/${pname}-${version}/module";
+
+  meta = with lib; {
+    description = "Modules for generating parsers and lexical analyzers";
+    longDescription = ''
+      Not Yet Another Compiler Compiler is a set of guile modules for
+      generating computer language parsers and lexical analyzers.
+    '';
+    homepage = "https://savannah.nongnu.org/projects/nyacc";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.all;
+  };
+} ''
+  ungz --file ${src} --output nyacc.tar
+  mkdir -p ''${out}/share
+  cd ''${out}/share
+  untar --file ''${NIX_BUILD_TOP}/nyacc.tar
+''
