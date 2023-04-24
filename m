From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] minimal-bootstrap: rename from trusting-trust
Date: Mon, 24 Apr 2023 05:07:58 +0000
Message-ID: <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/d0594d2f4230dcd59182245e15ad7c35fae6ee41
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  18 +
 .../linux/minimal-bootstrap/mes/config.h      |   2 +
 .../linux/minimal-bootstrap/mes/default.nix   | 297 +++++++++++++++++
 .../stage0-posix/default.nix                  |  62 ++++
 .../minimal-bootstrap/stage0-posix/hex0.nix   |  14 +
 .../stage0-posix/kaem-minimal.nix             |  14 +
 .../stage0-posix/mescc-tools-extra/build.kaem |  20 ++
 .../mescc-tools-extra/default.nix             |  12 +
 .../stage0-posix/mescc-tools/build.kaem       | 184 +++++++++++
 .../stage0-posix/mescc-tools/default.nix      |  66 ++++
 .../stage0-posix/sources.nix                  |  40 +++
 .../stage0-posix/stage0-posix-x86.nix         | 310 ++++++++++++++++++
 .../minimal-bootstrap/stage0-posix/utils.nix  |  63 ++++
 .../tinycc/bootstrappable.nix                 | 160 +++++++++
 .../minimal-bootstrap/tinycc/default.nix      | 138 ++++++++
 .../linux/trusting-trust/default.nix          |  18 -
 .../linux/trusting-trust/mes/config.h         |   2 -
 .../linux/trusting-trust/mes/default.nix      | 297 -----------------
 .../trusting-trust/stage0-posix/default.nix   |  62 ----
 .../trusting-trust/stage0-posix/hex0.nix      |  14 -
 .../stage0-posix/kaem-minimal.nix             |  14 -
 .../stage0-posix/mescc-tools-extra/build.kaem |  20 --
 .../mescc-tools-extra/default.nix             |  12 -
 .../stage0-posix/mescc-tools/build.kaem       | 184 -----------
 .../stage0-posix/mescc-tools/default.nix      |  66 ----
 .../trusting-trust/stage0-posix/sources.nix   |  40 ---
 .../stage0-posix/stage0-posix-x86.nix         | 310 ------------------
 .../trusting-trust/stage0-posix/utils.nix     |  63 ----
 .../trusting-trust/tinycc/bootstrappable.nix  | 160 ---------
 .../linux/trusting-trust/tinycc/default.nix   | 138 --------
 pkgs/top-level/all-packages.nix               |   4 +-
 31 files changed, 1402 insertions(+), 1402 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/default.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/mes/config.h
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem-minimal.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/build.kaem
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/sources.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/stage0-posix-x86.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/tinycc/default.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/default.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/mes/config.h
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/mes/default.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/default.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/hex0.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/kaem-minimal.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools-extra/build.kaem
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools-extra/default.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/build.kaem
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/default.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/sources.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/stage0-posix-x86.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/stage0-posix/utils.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/tinycc/bootstrappable.nix
 delete mode 100644 pkgs/os-specific/linux/trusting-trust/tinycc/default.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
new file mode 100644
index 000000000000..24b9f735f949
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -0,0 +1,18 @@
+{ lib
+, newScope
+, system
+}:
+
+lib.makeScope newScope (self: with self; {
+  callPackage = self.callPackage;
+
+  fetchurl = import ../../../build-support/fetchurl/boot.nix {
+    inherit system;
+  };
+
+  inherit (callPackage ./stage0-posix { }) kaem mkKaemDerivation m2libc mescc-tools mescc-tools-extra writeTextFile writeText;
+
+  mes = callPackage ./mes { };
+
+  tinycc-with-mes-libc = callPackage ./tinycc/default.nix { };
+})
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/config.h b/pkgs/os-specific/linux/minimal-bootstrap/mes/config.h
new file mode 100644
index 000000000000..6501827d12ce
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/config.h
@@ -0,0 +1,2 @@
+#undef SYSTEM_LIBC
+#define MES_VERSION "@VERSION@"
\ No newline at end of file
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
new file mode 100644
index 000000000000..3e04cc54c1c5
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
@@ -0,0 +1,297 @@
+{ mkKaemDerivation
+, fetchurl
+, writeText
+, m2libc
+, mescc-tools
+}:
+let
+  version = "0.24.2";
+  ARCH = "x86";
+
+  src = fetchurl {
+    url = "mirror://gnu/mes/mes-${version}.tar.gz";
+    sha256 = "0vp8v88zszh1imm3dvdfi3m8cywshdj7xcrsq4cgmss69s2y1nkx";
+  };
+
+  nyaccVersion = "1.00.2";
+  nyaccModules = builtins.fetchTarball {
+    url = "http://download.savannah.nongnu.org/releases/nyacc/nyacc-${nyaccVersion}.tar.gz";
+    sha256 = "06rg6pn4k8smyydwls1abc9h702cri3z65ac9gvc4rxxklpynslk";
+  };
+in
+(mkKaemDerivation {
+  pname = "mes";
+  inherit version;
+
+  # Adapted from https://github.com/fosslinux/live-bootstrap/blob/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/mes-0.24.2/mes-0.24.2.kaem
+  buildPhase = ''
+    # Unpack source
+    ungz --file ${src} --output mes.tar
+    mkdir ''${out} ''${out}/bin ''${out}/share
+    cd ''${out}/share
+    untar --non-strict --file ''${NIX_BUILD_TOP}/mes.tar # ignore symlinks
+
+    MES_PREFIX=''${out}/share/mes-${version}
+    LIBDIR=''${MES_PREFIX}/lib
+
+    cd ''${MES_PREFIX}
+
+    cp ${./config.h} include/mes/config.h
+    replace --file include/mes/config.h --output include/mes/config.h --match-on @VERSION@ --replace-with ${version}
+
+    mkdir include/arch
+    cp include/linux/x86/syscall.h include/arch/syscall.h
+    cp include/linux/x86/kernel-stat.h include/arch/kernel-stat.h
+
+    # Remove pregenerated files
+    rm mes/module/mes/psyntax.pp mes/module/mes/psyntax.pp.header
+
+    # These files are symlinked in the repo
+    cp mes/module/srfi/srfi-9-struct.mes mes/module/srfi/srfi-9.mes
+    cp mes/module/srfi/srfi-9/gnu-struct.mes mes/module/srfi/srfi-9/gnu.mes
+
+    # Fixes to support newer M2-Planet
+    catm x86_defs.M1 ${m2libc}/x86/x86_defs.M1 lib/m2/x86/x86_defs.M1
+    cp x86_defs.M1 lib/m2/x86/x86_defs.M1
+    rm x86_defs.M1
+
+    # Remove environment impurities
+    __GUILE_LOAD_PATH="\"''${MES_PREFIX}/mes/module:''${MES_PREFIX}/module:${nyaccModules}/module\""
+    boot0_scm=mes/module/mes/boot-0.scm
+    guile_mes=mes/module/mes/guile.mes
+    replace --file ''${boot0_scm} --output ''${boot0_scm} --match-on "(getenv \"GUILE_LOAD_PATH\")" --replace-with ''${__GUILE_LOAD_PATH}
+    replace --file ''${guile_mes} --output ''${guile_mes} --match-on "(getenv \"GUILE_LOAD_PATH\")" --replace-with ''${__GUILE_LOAD_PATH}
+
+    module_mescc_scm=module/mescc/mescc.scm
+    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"M1\")" --replace-with "\"${mescc-tools}/bin/M1\""
+    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"HEX2\")" --replace-with "\"${mescc-tools}/bin/hex2\""
+    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"BLOOD_ELF\")" --replace-with "\"${mescc-tools}/bin/blood-elf\""
+    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"srcdest\")" --replace-with "\"''${MES_PREFIX}\""
+
+    mes_c=src/mes.c
+    replace --file ''${mes_c} --output ''${mes_c} --match-on "getenv (\"MES_PREFIX\")" --replace-with "\"''${MES_PREFIX}\""
+    replace --file ''${mes_c} --output ''${mes_c} --match-on "getenv (\"srcdest\")" --replace-with "\"''${MES_PREFIX}\""
+
+    gc_c=src/gc.c
+    replace --file ''${gc_c} --output ''${gc_c} --match-on "getenv (\"MES_ARENA\")" --replace-with "\"100000000\""
+    replace --file ''${gc_c} --output ''${gc_c} --match-on "getenv (\"MES_MAX_ARENA\")" --replace-with "\"100000000\""
+    replace --file ''${gc_c} --output ''${gc_c} --match-on "getenv (\"MES_STACK\")" --replace-with "\"6000000\""
+
+    # Create mescc.scm
+    mescc_in=scripts/mescc.scm.in
+    replace --file ''${mescc_in} --output ''${mescc_in} --match-on "(getenv \"MES_PREFIX\")" --replace-with "\"''${MES_PREFIX}\""
+    replace --file ''${mescc_in} --output ''${mescc_in} --match-on "(getenv \"includedir\")" --replace-with "\"''${MES_PREFIX}/include\""
+    replace --file ''${mescc_in} --output ''${mescc_in} --match-on "(getenv \"libdir\")" --replace-with "\"''${MES_PREFIX}/lib\""
+    replace --file ''${mescc_in} --output ''${mescc_in} --match-on @prefix@ --replace-with ''${MES_PREFIX}
+    replace --file ''${mescc_in} --output ''${mescc_in} --match-on @VERSION@ --replace-with ${version}
+    replace --file ''${mescc_in} --output ''${mescc_in} --match-on @mes_cpu@ --replace-with ${ARCH}
+    replace --file ''${mescc_in} --output ''${mescc_in} --match-on @mes_kernel@ --replace-with linux
+    cp ''${mescc_in} ''${out}/bin/mescc.scm
+    chmod 555 ''${out}/bin/mescc.scm
+
+    # Build mes-m2
+    mes_cpu=${ARCH}
+    stage0_cpu=${ARCH}
+    kaem --verbose --strict --file kaem.run
+    cp bin/mes-m2 ''${out}/bin/mes-m2
+    chmod 555 ''${out}/bin/mes-m2
+
+
+    # Recompile Mes and Mes C library using mes-m2 bootstrapped Mes
+    cd ''${NIX_BUILD_TOP}
+    alias mescc="''${out}/bin/mes-m2 -e main ''${out}/bin/mescc.scm -D HAVE_CONFIG_H=1 -I ''${MES_PREFIX}/include -I ''${MES_PREFIX}/include/linux/x86 -c"
+
+    # Start with crt1.o
+    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/crt1.c
+
+    # Now for libc-mini.a
+    mescc ''${MES_PREFIX}/lib/mes/eputs.c
+    mescc ''${MES_PREFIX}/lib/mes/oputs.c
+    mescc ''${MES_PREFIX}/lib/mes/globals.c
+    mescc ''${MES_PREFIX}/lib/stdlib/exit.c
+    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/_exit.c
+    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/_write.c
+    mescc ''${MES_PREFIX}/lib/stdlib/puts.c
+    mescc ''${MES_PREFIX}/lib/string/strlen.c
+    mescc ''${MES_PREFIX}/lib/mes/mini-write.c
+    catm libc-mini.a eputs.o oputs.o globals.o exit.o _exit.o _write.o puts.o strlen.o mini-write.o
+    catm libc-mini.s eputs.s oputs.s globals.s exit.s _exit.s _write.s puts.s strlen.s mini-write.s
+
+    # libmescc.a
+    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/syscall-internal.c
+    catm libmescc.a globals.o syscall-internal.o
+    catm libmescc.s globals.s syscall-internal.s
+
+    # libc.a
+    mescc ''${MES_PREFIX}/lib/ctype/isnumber.c
+    mescc ''${MES_PREFIX}/lib/mes/abtol.c
+    mescc ''${MES_PREFIX}/lib/mes/cast.c
+    mescc ''${MES_PREFIX}/lib/mes/eputc.c
+    mescc ''${MES_PREFIX}/lib/mes/fdgetc.c
+    mescc ''${MES_PREFIX}/lib/mes/fdputc.c
+    mescc ''${MES_PREFIX}/lib/mes/fdputs.c
+    mescc ''${MES_PREFIX}/lib/mes/fdungetc.c
+    mescc ''${MES_PREFIX}/lib/mes/itoa.c
+    mescc ''${MES_PREFIX}/lib/mes/ltoa.c
+    mescc ''${MES_PREFIX}/lib/mes/ltoab.c
+    mescc ''${MES_PREFIX}/lib/mes/mes_open.c
+    mescc ''${MES_PREFIX}/lib/mes/ntoab.c
+    mescc ''${MES_PREFIX}/lib/mes/oputc.c
+    mescc ''${MES_PREFIX}/lib/mes/ultoa.c
+    mescc ''${MES_PREFIX}/lib/mes/utoa.c
+    mescc ''${MES_PREFIX}/lib/ctype/isdigit.c
+    mescc ''${MES_PREFIX}/lib/ctype/isspace.c
+    mescc ''${MES_PREFIX}/lib/ctype/isxdigit.c
+    mescc ''${MES_PREFIX}/lib/mes/assert_msg.c
+    mescc ''${MES_PREFIX}/lib/posix/write.c
+    mescc ''${MES_PREFIX}/lib/stdlib/atoi.c
+    mescc ''${MES_PREFIX}/lib/linux/lseek.c
+    mescc ''${MES_PREFIX}/lib/mes/__assert_fail.c
+    mescc ''${MES_PREFIX}/lib/mes/__buffered_read.c
+    mescc ''${MES_PREFIX}/lib/mes/__mes_debug.c
+    mescc ''${MES_PREFIX}/lib/posix/execv.c
+    mescc ''${MES_PREFIX}/lib/posix/getcwd.c
+    mescc ''${MES_PREFIX}/lib/posix/getenv.c
+    mescc ''${MES_PREFIX}/lib/posix/isatty.c
+    mescc ''${MES_PREFIX}/lib/posix/open.c
+    mescc ''${MES_PREFIX}/lib/posix/buffered-read.c
+    mescc ''${MES_PREFIX}/lib/posix/setenv.c
+    mescc ''${MES_PREFIX}/lib/posix/wait.c
+    mescc ''${MES_PREFIX}/lib/stdio/fgetc.c
+    mescc ''${MES_PREFIX}/lib/stdio/fputc.c
+    mescc ''${MES_PREFIX}/lib/stdio/fputs.c
+    mescc ''${MES_PREFIX}/lib/stdio/getc.c
+    mescc ''${MES_PREFIX}/lib/stdio/getchar.c
+    mescc ''${MES_PREFIX}/lib/stdio/putc.c
+    mescc ''${MES_PREFIX}/lib/stdio/putchar.c
+    mescc ''${MES_PREFIX}/lib/stdio/ungetc.c
+    mescc ''${MES_PREFIX}/lib/stdlib/free.c
+    mescc ''${MES_PREFIX}/lib/stdlib/realloc.c
+    mescc ''${MES_PREFIX}/lib/string/memchr.c
+    mescc ''${MES_PREFIX}/lib/string/memcmp.c
+    mescc ''${MES_PREFIX}/lib/string/memcpy.c
+    mescc ''${MES_PREFIX}/lib/string/memmove.c
+    mescc ''${MES_PREFIX}/lib/string/memset.c
+    mescc ''${MES_PREFIX}/lib/string/strcmp.c
+    mescc ''${MES_PREFIX}/lib/string/strcpy.c
+    mescc ''${MES_PREFIX}/lib/string/strncmp.c
+    mescc ''${MES_PREFIX}/lib/posix/raise.c
+    mescc ''${MES_PREFIX}/lib/linux/access.c
+    mescc ''${MES_PREFIX}/lib/linux/brk.c
+    mescc ''${MES_PREFIX}/lib/linux/chmod.c
+    mescc ''${MES_PREFIX}/lib/linux/clock_gettime.c
+    mescc ''${MES_PREFIX}/lib/linux/dup.c
+    mescc ''${MES_PREFIX}/lib/linux/dup2.c
+    mescc ''${MES_PREFIX}/lib/linux/execve.c
+    mescc ''${MES_PREFIX}/lib/linux/fork.c
+    mescc ''${MES_PREFIX}/lib/linux/fsync.c
+    mescc ''${MES_PREFIX}/lib/linux/_getcwd.c
+    mescc ''${MES_PREFIX}/lib/linux/gettimeofday.c
+    mescc ''${MES_PREFIX}/lib/linux/ioctl3.c
+    mescc ''${MES_PREFIX}/lib/linux/malloc.c
+    mescc ''${MES_PREFIX}/lib/linux/_open3.c
+    mescc ''${MES_PREFIX}/lib/linux/_read.c
+    mescc ''${MES_PREFIX}/lib/linux/time.c
+    mescc ''${MES_PREFIX}/lib/linux/unlink.c
+    mescc ''${MES_PREFIX}/lib/linux/waitpid.c
+    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/syscall.c
+    mescc ''${MES_PREFIX}/lib/linux/getpid.c
+    mescc ''${MES_PREFIX}/lib/linux/kill.c
+    catm libc.a eputs.o oputs.o globals.o exit.o _exit.o _write.o puts.o strlen.o isnumber.o abtol.o cast.o eputc.o fdgetc.o fdputc.o fdputs.o fdungetc.o itoa.o ltoa.o ltoab.o mes_open.o ntoab.o oputc.o ultoa.o utoa.o isdigit.o isspace.o isxdigit.o assert_msg.o write.o atoi.o lseek.o __assert_fail.o __buffered_read.o __mes_debug.o execv.o getcwd.o getenv.o isatty.o open.o buffered-read.o setenv.o wait.o fgetc.o fputc.o fputs.o getc.o getchar.o putc.o putchar.o ungetc.o free.o malloc.o realloc.o memchr.o memcmp.o memcpy.o memmove.o memset.o strcmp.o strcpy.o strncmp.o raise.o access.o brk.o chmod.o clock_gettime.o dup.o dup2.o execve.o fork.o fsync.o _getcwd.o gettimeofday.o ioctl3.o _open3.o _read.o time.o unlink.o waitpid.o syscall.o getpid.o kill.o
+    catm libc.s eputs.s oputs.s globals.s exit.s _exit.s _write.s puts.s strlen.s isnumber.s abtol.s cast.s eputc.s fdgetc.s fdputc.s fdputs.s fdungetc.s itoa.s ltoa.s ltoab.s mes_open.s ntoab.s oputc.s ultoa.s utoa.s isdigit.s isspace.s isxdigit.s assert_msg.s write.s atoi.s lseek.s __assert_fail.s __buffered_read.s __mes_debug.s execv.s getcwd.s getenv.s isatty.s open.s buffered-read.s setenv.s wait.s fgetc.s fputc.s fputs.s getc.s getchar.s putc.s putchar.s ungetc.s free.s malloc.s realloc.s memchr.s memcmp.s memcpy.s memmove.s memset.s strcmp.s strcpy.s strncmp.s raise.s access.s brk.s chmod.s clock_gettime.s dup.s dup2.s execve.s fork.s fsync.s _getcwd.s gettimeofday.s ioctl3.s _open3.s _read.s time.s unlink.s waitpid.s syscall.s getpid.s kill.s
+
+    # libc+tcc.a
+    mescc ''${MES_PREFIX}/lib/ctype/islower.c
+    mescc ''${MES_PREFIX}/lib/ctype/isupper.c
+    mescc ''${MES_PREFIX}/lib/ctype/tolower.c
+    mescc ''${MES_PREFIX}/lib/ctype/toupper.c
+    mescc ''${MES_PREFIX}/lib/mes/abtod.c
+    mescc ''${MES_PREFIX}/lib/mes/dtoab.c
+    mescc ''${MES_PREFIX}/lib/mes/search-path.c
+    mescc ''${MES_PREFIX}/lib/posix/execvp.c
+    mescc ''${MES_PREFIX}/lib/stdio/fclose.c
+    mescc ''${MES_PREFIX}/lib/stdio/fdopen.c
+    mescc ''${MES_PREFIX}/lib/stdio/ferror.c
+    mescc ''${MES_PREFIX}/lib/stdio/fflush.c
+    mescc ''${MES_PREFIX}/lib/stdio/fopen.c
+    mescc ''${MES_PREFIX}/lib/stdio/fprintf.c
+    mescc ''${MES_PREFIX}/lib/stdio/fread.c
+    mescc ''${MES_PREFIX}/lib/stdio/fseek.c
+    mescc ''${MES_PREFIX}/lib/stdio/ftell.c
+    mescc ''${MES_PREFIX}/lib/stdio/fwrite.c
+    mescc ''${MES_PREFIX}/lib/stdio/printf.c
+    mescc ''${MES_PREFIX}/lib/stdio/remove.c
+    mescc ''${MES_PREFIX}/lib/stdio/snprintf.c
+    mescc ''${MES_PREFIX}/lib/stdio/sprintf.c
+    mescc ''${MES_PREFIX}/lib/stdio/sscanf.c
+    mescc ''${MES_PREFIX}/lib/stdio/vfprintf.c
+    mescc ''${MES_PREFIX}/lib/stdio/vprintf.c
+    mescc ''${MES_PREFIX}/lib/stdio/vsnprintf.c
+    mescc ''${MES_PREFIX}/lib/stdio/vsprintf.c
+    mescc ''${MES_PREFIX}/lib/stdio/vsscanf.c
+    mescc ''${MES_PREFIX}/lib/stdlib/calloc.c
+    mescc ''${MES_PREFIX}/lib/stdlib/qsort.c
+    mescc ''${MES_PREFIX}/lib/stdlib/strtod.c
+    mescc ''${MES_PREFIX}/lib/stdlib/strtof.c
+    mescc ''${MES_PREFIX}/lib/stdlib/strtol.c
+    mescc ''${MES_PREFIX}/lib/stdlib/strtold.c
+    mescc ''${MES_PREFIX}/lib/stdlib/strtoll.c
+    mescc ''${MES_PREFIX}/lib/stdlib/strtoul.c
+    mescc ''${MES_PREFIX}/lib/stdlib/strtoull.c
+    mescc ''${MES_PREFIX}/lib/string/memmem.c
+    mescc ''${MES_PREFIX}/lib/string/strcat.c
+    mescc ''${MES_PREFIX}/lib/string/strchr.c
+    mescc ''${MES_PREFIX}/lib/string/strlwr.c
+    mescc ''${MES_PREFIX}/lib/string/strncpy.c
+    mescc ''${MES_PREFIX}/lib/string/strrchr.c
+    mescc ''${MES_PREFIX}/lib/string/strstr.c
+    mescc ''${MES_PREFIX}/lib/string/strupr.c
+    mescc ''${MES_PREFIX}/lib/stub/sigaction.c
+    mescc ''${MES_PREFIX}/lib/stub/ldexp.c
+    mescc ''${MES_PREFIX}/lib/stub/mprotect.c
+    mescc ''${MES_PREFIX}/lib/stub/localtime.c
+    mescc ''${MES_PREFIX}/lib/stub/sigemptyset.c
+    mescc ''${MES_PREFIX}/lib/x86-mes-mescc/setjmp.c
+    mescc ''${MES_PREFIX}/lib/linux/close.c
+    mescc ''${MES_PREFIX}/lib/linux/rmdir.c
+    mescc ''${MES_PREFIX}/lib/linux/stat.c
+    catm libc+tcc.a libc.a islower.o isupper.o tolower.o toupper.o abtod.o dtoab.o search-path.o execvp.o fclose.o fdopen.o ferror.o fflush.o fopen.o fprintf.o fread.o fseek.o ftell.o fwrite.o printf.o remove.o snprintf.o sprintf.o sscanf.o vfprintf.o vprintf.o vsnprintf.o vsprintf.o vsscanf.o calloc.o qsort.o strtod.o strtof.o strtol.o strtold.o strtoll.o strtoul.o strtoull.o memmem.o strcat.o strchr.o strlwr.o strncpy.o strrchr.o strstr.o strupr.o sigaction.o ldexp.o mprotect.o localtime.o sigemptyset.o setjmp.o close.o rmdir.o stat.o
+    catm libc+tcc.s libc.s islower.s isupper.s tolower.s toupper.s abtod.s dtoab.s search-path.s execvp.s fclose.s fdopen.s ferror.s fflush.s fopen.s fprintf.s fread.s fseek.s ftell.s fwrite.s printf.s remove.s snprintf.s sprintf.s sscanf.s vfprintf.s vprintf.s vsnprintf.s vsprintf.s vsscanf.s calloc.s qsort.s strtod.s strtof.s strtol.s strtold.s strtoll.s strtoul.s strtoull.s memmem.s strcat.s strchr.s strlwr.s strncpy.s strrchr.s strstr.s strupr.s sigaction.s ldexp.s mprotect.s localtime.s sigemptyset.s setjmp.s close.s rmdir.s stat.s
+
+    # Build mes itself
+    mescc ''${MES_PREFIX}/src/builtins.c
+    mescc ''${MES_PREFIX}/src/cc.c
+    mescc ''${MES_PREFIX}/src/core.c
+    mescc ''${MES_PREFIX}/src/display.c
+    mescc ''${MES_PREFIX}/src/eval-apply.c
+    mescc ''${MES_PREFIX}/src/gc.c
+    mescc ''${MES_PREFIX}/src/globals.c
+    mescc ''${MES_PREFIX}/src/hash.c
+    mescc ''${MES_PREFIX}/src/lib.c
+    mescc ''${MES_PREFIX}/src/math.c
+    mescc ''${MES_PREFIX}/src/mes.c
+    mescc ''${MES_PREFIX}/src/module.c
+    mescc ''${MES_PREFIX}/src/posix.c
+    mescc ''${MES_PREFIX}/src/reader.c
+    mescc ''${MES_PREFIX}/src/stack.c
+    mescc ''${MES_PREFIX}/src/string.c
+    mescc ''${MES_PREFIX}/src/struct.c
+    mescc ''${MES_PREFIX}/src/symbol.c
+    mescc ''${MES_PREFIX}/src/vector.c
+
+    # Install libraries
+    cp libc.a ''${MES_PREFIX}/lib/x86-mes/
+    cp libc+tcc.a ''${MES_PREFIX}/lib/x86-mes/
+    cp libmescc.a ''${MES_PREFIX}/lib/x86-mes/
+    cp libc.s ''${MES_PREFIX}/lib/x86-mes/
+    cp libc+tcc.s ''${MES_PREFIX}/lib/x86-mes/
+    cp libmescc.s ''${MES_PREFIX}/lib/x86-mes/
+    cp crt1.o ''${MES_PREFIX}/lib/x86-mes/
+    cp crt1.s ''${MES_PREFIX}/lib/x86-mes/
+
+    # Link everything into new mes executable
+    ''${out}/bin/mes-m2 -e main ''${out}/bin/mescc.scm -- --base-address 0x08048000 -L ''${MES_PREFIX}/lib -nostdlib -o ''${out}/bin/mes -L . crt1.o builtins.o cc.o core.o display.o eval-apply.o gc.o globals.o hash.o lib.o math.o mes.o module.o posix.o reader.o stack.o string.o struct.o symbol.o vector.o -lc -lmescc
+  '';
+}) // {
+  mesPrefix = "/share/mes-${version}";
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
new file mode 100644
index 000000000000..d7643ee97224
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, system
+, newScope
+}:
+
+lib.makeScope newScope (self: with self; {
+  callPackage = self.callPackage;
+
+  runBareCommand = pname: builder: args: derivation {
+    inherit system builder args;
+    name = "${pname}-${version}";
+  };
+
+  inherit (callPackage ./sources.nix { }) version bootstrap-seeds-src m2-mesoplanet-src m2-planet-src m2libc mescc-tools-src mescc-tools-extra-src stage0-posix-x86-src;
+
+  hex0 = callPackage ./hex0.nix { };
+
+  kaem-minimal = callPackage ./kaem-minimal.nix { };
+
+  inherit (callPackage ./stage0-posix-x86.nix { }) blood-elf-0 hex2 kaem-unwrapped M1 M2;
+
+  mkKaemDerivation0 = args@{
+    name,
+    script,
+    ...
+  }:
+    derivation ({
+      inherit system name;
+      builder = kaem-unwrapped;
+      args = [
+        "--verbose"
+        "--strict"
+        "--file"
+        script
+      ];
+
+      ARCH = "x86";
+      OPERATING_SYSTEM = "linux";
+      BLOOD_FLAG = " ";
+      BASE_ADDRESS = "0x8048000";
+      ENDIAN_FLAG = "--little-endian";
+    } // (builtins.removeAttrs args [ "name" "script" ]));
+
+  mescc-tools = callPackage ./mescc-tools { };
+
+  mescc-tools-extra = callPackage ./mescc-tools-extra { };
+
+  inherit (callPackage ./utils.nix { }) writeTextFile writeText mkKaemDerivation;
+
+  # Now that mescc-tools-extra is available we can install kaem at /bin/kaem
+  # to make it findable in environments
+  kaem = mkKaemDerivation0 {
+    name = "kaem-${version}";
+    script = builtins.toFile "kaem-wrapper.kaem" ''
+      mkdir -p ''${out}/bin
+      cp ''${kaem-unwrapped} ''${out}/bin/kaem
+      chmod 555 ''${out}/bin/kaem
+    '';
+    PATH = lib.makeBinPath [ mescc-tools-extra ];
+    inherit kaem-unwrapped;
+  };
+})
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
new file mode 100644
index 000000000000..50c293a44706
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
@@ -0,0 +1,14 @@
+{ runBareCommand
+, system
+, bootstrap-seeds-src
+}:
+let
+  throwSystem = throw "Unsupported system: ${system}";
+  arch = {
+    i686-linux = "x86";
+  }.${system} or throwSystem;
+
+  seed = "${bootstrap-seeds-src}/POSIX/${arch}/hex0-seed";
+  src = "${bootstrap-seeds-src}/POSIX/${arch}/hex0_${arch}.hex0";
+in
+runBareCommand "hex0" seed [ src (placeholder "out") ]
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem-minimal.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem-minimal.nix
new file mode 100644
index 000000000000..a142fb352933
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem-minimal.nix
@@ -0,0 +1,14 @@
+{ runBareCommand
+, system
+, bootstrap-seeds-src
+, hex0
+}:
+let
+  throwSystem = throw "Unsupported system: ${system}";
+  arch = {
+    i686-linux = "x86";
+  }.${system} or throwSystem;
+
+  src = "${bootstrap-seeds-src}/POSIX/${arch}/kaem-minimal.hex0";
+in
+runBareCommand "kaem-minimal" hex0 [ src (placeholder "out") ]
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/build.kaem b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/build.kaem
new file mode 100644
index 000000000000..871762fe1bae
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/build.kaem
@@ -0,0 +1,20 @@
+# This is a modified version of mescc-tools-extra/mescc-tools-extra.kaem
+# https://github.com/oriansj/mescc-tools-extra/blob/ec53af69d6d2119b47b369cd0ec37ac806e7ad60/mescc-tools-extra.kaem
+
+alias CC="${mescc-tools}/bin/M2-Mesoplanet --operating-system ${OPERATING_SYSTEM} --architecture ${ARCH} -f"
+
+# Create output folder
+CC ${src}/mkdir.c -o ./mkdir
+./mkdir -p ${out}/bin
+
+CC ${src}/sha256sum.c -o ${out}/bin/sha256sum
+CC ${src}/match.c -o ${out}/bin/match
+CC ${src}/mkdir.c -o ${out}/bin/mkdir
+CC ${src}/untar.c -o ${out}/bin/untar
+CC ${src}/ungz.c -o ${out}/bin/ungz
+CC ${src}/unbz2.c -o ${out}/bin/unbz2
+CC ${src}/catm.c -o ${out}/bin/catm
+CC ${src}/cp.c -o ${out}/bin/cp
+CC ${src}/chmod.c -o ${out}/bin/chmod
+CC ${src}/rm.c -o ${out}/bin/rm
+CC ${src}/replace.c -o ${out}/bin/replace
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix
new file mode 100644
index 000000000000..f1943508b205
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix
@@ -0,0 +1,12 @@
+{ mkKaemDerivation0
+, mescc-tools-extra-src
+, mescc-tools
+, version
+}:
+mkKaemDerivation0 {
+  name = "mescc-tools-extra-${version}";
+  script = ./build.kaem;
+
+  src = mescc-tools-extra-src;
+  inherit mescc-tools;
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem
new file mode 100644
index 000000000000..7d87db13bae2
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem
@@ -0,0 +1,184 @@
+# This is a modified version of stage0-posix/x86/mescc-tools-full-kaem.kaem
+# https://github.com/oriansj/stage0-posix-x86/blob/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa/mescc-tools-full-kaem.kaem
+
+${mkdir} -p ${out}/bin
+${cp} ${M2} ${out}/bin/M2
+${chmod} 0555 ${out}/bin/M2
+${cp} ${M1} ${out}/bin/M1
+${chmod} 0555 ${out}/bin/M1
+${cp} ${hex2} ${out}/bin/hex2
+${chmod} 0555 ${out}/bin/hex2
+
+# M2-Mesoplanet searches for runtime dependencies in environment variables
+# We can hardcode them with the "replace" utility from mescc-tools-extra
+${replace} \
+	--file ${m2-mesoplanet-src}/cc.c \
+	--output ./cc_patched.c \
+	--match-on "env_lookup(\"M2LIBC_PATH\")" \
+	--replace-with "\"${m2libc}\""
+${replace} \
+	--file ${m2-mesoplanet-src}/cc_spawn.c \
+	--output ./cc_spawn_patched.c \
+	--match-on "env_lookup(\"PATH\")" \
+	--replace-with "\"${out}/bin:\""
+
+###############################################
+# Phase-12 Build M2-Mesoplanet from M2-Planet #
+###############################################
+
+${M2} --architecture ${ARCH} \
+  -f ${m2libc}/sys/types.h \
+  -f ${m2libc}/stddef.h \
+  -f ${m2libc}/${ARCH}/linux/fcntl.c \
+  -f ${m2libc}/fcntl.c \
+  -f ${m2libc}/${ARCH}/linux/unistd.c \
+  -f ${m2libc}/${ARCH}/linux/sys/stat.c \
+  -f ${m2libc}/stdlib.c \
+  -f ${m2libc}/stdio.h \
+  -f ${m2libc}/stdio.c \
+  -f ${m2libc}/string.c \
+  -f ${m2libc}/bootstrappable.c \
+  -f ${m2-mesoplanet-src}/cc.h \
+  -f ${m2-mesoplanet-src}/cc_globals.c \
+  -f ${m2-mesoplanet-src}/cc_env.c \
+  -f ${m2-mesoplanet-src}/cc_reader.c \
+  -f ./cc_spawn_patched.c \
+  -f ${m2-mesoplanet-src}/cc_core.c \
+  -f ${m2-mesoplanet-src}/cc_macro.c \
+  -f ./cc_patched.c \
+  --debug \
+  -o ./M2-Mesoplanet-1.M1
+
+${blood-elf-0} ${ENDIAN_FLAG} ${BLOOD_FLAG} -f ./M2-Mesoplanet-1.M1 -o ./M2-Mesoplanet-1-footer.M1
+
+${M1} --architecture ${ARCH} \
+  ${ENDIAN_FLAG} \
+  -f ${m2libc}/${ARCH}/${ARCH}_defs.M1 \
+  -f ${m2libc}/${ARCH}/libc-full.M1 \
+  -f ./M2-Mesoplanet-1.M1 \
+  -f ./M2-Mesoplanet-1-footer.M1 \
+  -o ./M2-Mesoplanet-1.hex2
+
+${hex2} --architecture ${ARCH} \
+  ${ENDIAN_FLAG} \
+  --base-address ${BASE_ADDRESS} \
+  -f ${m2libc}/${ARCH}/ELF-${ARCH}-debug.hex2 \
+  -f ./M2-Mesoplanet-1.hex2 \
+  -o ${out}/bin/M2-Mesoplanet
+
+#################################################
+# Phase-13 Build final blood-elf from C sources #
+#################################################
+
+${M2} --architecture ${ARCH} \
+	-f ${m2libc}/sys/types.h \
+	-f ${m2libc}/stddef.h \
+	-f ${m2libc}/${ARCH}/linux/fcntl.c \
+	-f ${m2libc}/fcntl.c \
+	-f ${m2libc}/${ARCH}/linux/unistd.c \
+	-f ${m2libc}/stdlib.c \
+	-f ${m2libc}/stdio.h \
+	-f ${m2libc}/stdio.c \
+	-f ${m2libc}/bootstrappable.c \
+	-f ${mescc-tools-src}/stringify.c \
+	-f ${mescc-tools-src}/blood-elf.c \
+	--debug \
+	-o ./blood-elf-1.M1
+
+${blood-elf-0} ${BLOOD_FLAG} ${ENDIAN_FLAG} -f ./blood-elf-1.M1 -o ./blood-elf-1-footer.M1
+${M1} --architecture ${ARCH} \
+	${ENDIAN_FLAG} \
+	-f ${m2libc}/${ARCH}/${ARCH}_defs.M1 \
+	-f ${m2libc}/${ARCH}/libc-full.M1 \
+	-f ./blood-elf-1.M1 \
+	-f ./blood-elf-1-footer.M1 \
+	-o ./blood-elf-1.hex2
+
+${hex2} --architecture ${ARCH} \
+	${ENDIAN_FLAG} \
+	--base-address ${BASE_ADDRESS} \
+	-f ${m2libc}/${ARCH}/ELF-${ARCH}-debug.hex2 \
+	-f ./blood-elf-1.hex2 \
+	-o ${out}/bin/blood-elf
+
+# Now we have our shipping debuggable blood-elf, the rest will be down hill from
+# here as we have ALL of the core pieces of compiling and assembling debuggable
+# programs in a debuggable form with corresponding C source code.
+
+#############################################
+# Phase-14 Build get_machine from C sources #
+#############################################
+
+${M2} --architecture ${ARCH} \
+	-f ${m2libc}/sys/types.h \
+	-f ${m2libc}/stddef.h \
+	-f ${m2libc}/${ARCH}/linux/unistd.c \
+	-f ${m2libc}/${ARCH}/linux/fcntl.c \
+	-f ${m2libc}/fcntl.c \
+	-f ${m2libc}/stdlib.c \
+	-f ${m2libc}/stdio.h \
+	-f ${m2libc}/stdio.c \
+	-f ${m2libc}/bootstrappable.c \
+	-f ${mescc-tools-src}/get_machine.c \
+	--debug \
+	-o get_machine.M1
+
+${out}/bin/blood-elf ${BLOOD_FLAG} ${ENDIAN_FLAG} -f ./get_machine.M1 -o ./get_machine-footer.M1
+
+${M1} --architecture ${ARCH} \
+	${ENDIAN_FLAG} \
+	-f ${m2libc}/${ARCH}/${ARCH}_defs.M1 \
+	-f ${m2libc}/${ARCH}/libc-full.M1 \
+	-f ./get_machine.M1 \
+	-f ./get_machine-footer.M1 \
+	-o ./get_machine.hex2
+
+${hex2} --architecture ${ARCH} \
+	${ENDIAN_FLAG} \
+	--base-address ${BASE_ADDRESS} \
+	-f ${m2libc}/${ARCH}/ELF-${ARCH}-debug.hex2 \
+	-f ./get_machine.hex2 \
+	-o ${out}/bin/get_machine
+
+############################################
+# Phase-15 Build M2-Planet from M2-Planet  #
+############################################
+
+${M2} --architecture ${ARCH} \
+	-f ${m2libc}/sys/types.h \
+	-f ${m2libc}/stddef.h \
+	-f ${m2libc}/${ARCH}/linux/unistd.c \
+	-f ${m2libc}/${ARCH}/linux/fcntl.c \
+	-f ${m2libc}/fcntl.c \
+	-f ${m2libc}/stdlib.c \
+	-f ${m2libc}/stdio.h \
+	-f ${m2libc}/stdio.c \
+	-f ${m2libc}/bootstrappable.c \
+	-f ${m2-planet-src}/cc.h \
+	-f ${m2-planet-src}/cc_globals.c \
+	-f ${m2-planet-src}/cc_reader.c \
+	-f ${m2-planet-src}/cc_strings.c \
+	-f ${m2-planet-src}/cc_types.c \
+	-f ${m2-planet-src}/cc_core.c \
+	-f ${m2-planet-src}/cc_macro.c \
+	-f ${m2-planet-src}/cc.c \
+	--debug \
+	-o ./M2-1.M1
+
+${out}/bin/blood-elf ${ENDIAN_FLAG} ${BLOOD_FLAG} -f ./M2-1.M1 -o ./M2-1-footer.M1
+
+${M1} --architecture ${ARCH} \
+	${ENDIAN_FLAG} \
+	-f ${m2libc}/${ARCH}/${ARCH}_defs.M1 \
+	-f ${m2libc}/${ARCH}/libc-full.M1 \
+	-f ./M2-1.M1 \
+	-f ./M2-1-footer.M1 \
+	-o ./M2-1.hex2
+
+${hex2} --architecture ${ARCH} \
+	${ENDIAN_FLAG} \
+	--base-address ${BASE_ADDRESS} \
+	-f ${m2libc}/${ARCH}/ELF-${ARCH}-debug.hex2 \
+	-f ./M2-1.hex2 \
+	-o ${out}/bin/M2-Planet
+
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix
new file mode 100644
index 000000000000..8e5e8a463b04
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, mkKaemDerivation0
+, M1
+, M2
+, blood-elf-0
+, hex2
+, m2libc
+, m2-mesoplanet-src
+, m2-planet-src
+, mescc-tools-src
+, mescc-tools-extra-src
+, version
+}:
+
+let
+  # We need a few tools from mescc-tools-extra to assemble the output folder
+  buildMesccToolsExtraUtil = name:
+    mkKaemDerivation0 {
+      name = "mescc-tools-extra-${name}-${version}";
+      script = builtins.toFile "build-${name}.kaem" ''
+        ''${M2} --architecture ''${ARCH} \
+          -f ''${m2libc}/sys/types.h \
+          -f ''${m2libc}/stddef.h \
+          -f ''${m2libc}/''${ARCH}/linux/fcntl.c \
+          -f ''${m2libc}/fcntl.c \
+          -f ''${m2libc}/''${ARCH}/linux/unistd.c \
+          -f ''${m2libc}/''${ARCH}/linux/sys/stat.c \
+          -f ''${m2libc}/stdlib.c \
+          -f ''${m2libc}/stdio.h \
+          -f ''${m2libc}/stdio.c \
+          -f ''${m2libc}/string.c \
+          -f ''${m2libc}/bootstrappable.c \
+          -f ''${mescc-tools-extra-src}/${name}.c \
+          --debug \
+          -o ${name}.M1
+
+        ''${blood-elf-0} ''${ENDIAN_FLAG} -f ${name}.M1 -o ${name}-footer.M1
+
+        ''${M1} --architecture ''${ARCH} \
+          ''${ENDIAN_FLAG} \
+          -f ''${m2libc}/''${ARCH}/''${ARCH}_defs.M1 \
+          -f ''${m2libc}/''${ARCH}/libc-full.M1 \
+          -f ${name}.M1 \
+          -f ${name}-footer.M1 \
+          -o ${name}.hex2
+
+        ''${hex2} --architecture ''${ARCH} \
+          ''${ENDIAN_FLAG} \
+          -f ''${m2libc}/''${ARCH}/ELF-''${ARCH}-debug.hex2 \
+          -f ${name}.hex2 \
+          --base-address ''${BASE_ADDRESS} \
+          -o ''${out}
+      '';
+      inherit M1 M2 blood-elf-0 hex2 m2libc mescc-tools-extra-src;
+    };
+  mkdir = buildMesccToolsExtraUtil "mkdir";
+  cp = buildMesccToolsExtraUtil "cp";
+  chmod = buildMesccToolsExtraUtil "chmod";
+  replace = buildMesccToolsExtraUtil "replace";
+in
+mkKaemDerivation0 {
+  name = "mescc-tools-${version}";
+  script = ./build.kaem;
+
+  inherit M1 M2 blood-elf-0 hex2 mkdir cp chmod replace m2libc m2-mesoplanet-src m2-planet-src mescc-tools-src;
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/sources.nix
new file mode 100644
index 000000000000..098b99f304ac
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/sources.nix
@@ -0,0 +1,40 @@
+{}:
+{
+  # Pinned from https://github.com/oriansj/stage0-posix/commit/4ad489ffc261ee036cfd33f20d939d7c5b05844e
+  version = "unstable-2023-04-16";
+
+  bootstrap-seeds-src = builtins.fetchTarball {
+    url = "https://github.com/oriansj/bootstrap-seeds/archive/e4974affa1934274a8b8c29f19c87e758e650f52.tar.gz";
+    sha256 = "0f325x9sixbv35b5s6cjd2qi41n84kmzia11n6w4r6rrldw6wci2";
+  };
+
+  m2-mesoplanet-src = builtins.fetchTarball {
+    url = "https://github.com/oriansj/M2-Mesoplanet/archive/4bf3e2eded821cf9b69fd63a033272197a8703f7.tar.gz";
+    sha256 = "0db13grmxg5hp1jj8vss2ms9c7znk319pkhmnd1ygzg5w8i2v0cj";
+  };
+
+  m2-planet-src = builtins.fetchTarball {
+    url = "https://github.com/oriansj/M2-Planet/archive/f02aaaf67bf004eccd5fd0efb33ced481a0d8346.tar.gz";
+    sha256 = "0bysizqr8nffzzjq6m59gs1m5z2smwfbymijjkxr3l8rxx819vck";
+  };
+
+  m2libc = builtins.fetchTarball {
+    url = "https://github.com/oriansj/M2libc/archive/1139b2bbf5f9c2618e52298917460ec75c345451.tar.gz";
+    sha256 = "113bsmpas8iwflnyjh34ap0p0y23bgdkca9viz9l87kwjbag5y4p";
+  };
+
+  mescc-tools-src = builtins.fetchTarball {
+    url = "https://github.com/oriansj/mescc-tools/archive/3f941824677d74b30d80de08436d63b783adc17f.tar.gz";
+    sha256 = "0cl5934giah2hdzi5q3w3qmkhpm7gx9qjc7nhbwvs3gbmq10nk36";
+  };
+
+  mescc-tools-extra-src = builtins.fetchTarball {
+    url = "https://github.com/oriansj/mescc-tools-extra/archive/ec53af69d6d2119b47b369cd0ec37ac806e7ad60.tar.gz";
+    sha256 = "1kn8mpx104ij9gxifl10dbyalizyn3ifszj5i3msidvr5k7ciay1";
+  };
+
+  stage0-posix-x86-src = builtins.fetchTarball {
+    url = "https://github.com/oriansj/stage0-posix-x86/archive/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa.tar.gz";
+    sha256 = "0fih58js6kpflbx9bkl3ikpmbxljlfpg36s78dnaiy6nim36aw7d";
+  };
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/stage0-posix-x86.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/stage0-posix-x86.nix
new file mode 100644
index 000000000000..457aa04bd85a
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/stage0-posix-x86.nix
@@ -0,0 +1,310 @@
+# This is a translation of stage0-posix/stage0-posix/x86/mescc-tools-mini-kaem.kaem to nix
+# https://github.com/oriansj/stage0-posix-x86/blob/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa/mescc-tools-mini-kaem.kaem
+
+# Warning all binaries prior to the use of blood-elf will not be readable by
+# Objdump, you may need to use ndism or gdb to view the assembly in the binary.
+
+{ runBareCommand
+, system
+, hex0
+, stage0-posix-x86-src
+, m2libc
+, m2-planet-src
+, mescc-tools-src
+}:
+rec {
+  out = placeholder "out";
+
+  ################################
+  # Phase-1 Build hex1 from hex0 #
+  ################################
+
+  hex1 = runBareCommand "hex1" hex0 ["${stage0-posix-x86-src}/hex1_x86.hex0" out];
+
+  # hex1 adds support for single character labels and is available in various forms
+  # in mescc-tools/x86_bootstrap to allow you various ways to verify correctness
+
+  ################################
+  # Phase-2 Build hex2 from hex1 #
+  ################################
+
+  hex2-0 = runBareCommand "hex2" hex1 ["${stage0-posix-x86-src}/hex2_x86.hex1" out];
+
+  # hex2 adds support for long labels and absolute addresses thus allowing it
+  # to function as an effective linker for later stages of the bootstrap
+  # This is a minimal version which will be used to bootstrap a much more advanced
+  # version in a later stage.
+
+  #################################
+  # Phase-2b Build catm from hex2 #
+  #################################
+
+  catm = runBareCommand "catm" hex2-0 ["${stage0-posix-x86-src}/catm_x86.hex2" out];
+
+  # catm removes the need for cat or shell support for redirection by providing
+  # equivalent functionality via catm output_file input1 input2 ... inputN
+
+  ##############################
+  # Phase-3 Build M0 from hex2 #
+  ##############################
+
+  M0_hex2 = runBareCommand "M0.hex2" catm [out "${stage0-posix-x86-src}/ELF-i386.hex2" "${stage0-posix-x86-src}/M0_x86.hex2"];
+  M0 = runBareCommand "M0" hex2-0 [M0_hex2 out];
+
+  # M0 is the architecture specific version of M1 and is by design single
+  # architecture only and will be replaced by the C code version of M1
+
+  ################################
+  # Phase-4 Build cc_x86 from M0 #
+  ################################
+
+  cc_x86-0_hex2 = runBareCommand "cc_x86-0.hex2" M0 ["${stage0-posix-x86-src}/cc_x86.M1" out];
+  cc_x86-1_hex2 = runBareCommand "cc_x86-1.hex2" catm [out "${stage0-posix-x86-src}/ELF-i386.hex2" cc_x86-0_hex2];
+  cc_x86 = runBareCommand "cc_x86" hex2-0 [cc_x86-1_hex2 out];
+
+  #######################################
+  # Phase-5 Build M2-Planet from cc_x86 #
+  #######################################
+
+  M2-0_c = runBareCommand "M2-0.c" catm [
+    out
+    "${m2libc}/x86/linux/bootstrap.c"
+    "${m2-planet-src}/cc.h"
+    "${m2libc}/bootstrappable.c"
+    "${m2-planet-src}/cc_globals.c"
+    "${m2-planet-src}/cc_reader.c"
+    "${m2-planet-src}/cc_strings.c"
+    "${m2-planet-src}/cc_types.c"
+    "${m2-planet-src}/cc_core.c"
+    "${m2-planet-src}/cc_macro.c"
+    "${m2-planet-src}/cc.c"
+  ];
+  M2-0_M1 = runBareCommand "M2-0.M1" cc_x86 [M2-0_c out];
+  M2-0-0_M1 = runBareCommand "M2-0-0.M1" catm [out "${stage0-posix-x86-src}/x86_defs.M1" "${stage0-posix-x86-src}/libc-core.M1" M2-0_M1];
+  M2-0_hex2 = runBareCommand "M2-0.hex2" M0 [M2-0-0_M1 out];
+  M2-0-0_hex2 = runBareCommand "M2-0-0.hex2" catm [out "${stage0-posix-x86-src}/ELF-i386.hex2" M2-0_hex2];
+  M2 = runBareCommand "M2" hex2-0 [M2-0-0_hex2 out];
+
+  ############################################
+  # Phase-6 Build blood-elf-0 from C sources #
+  ############################################
+
+  blood-elf-0_M1 = runBareCommand "blood-elf-0.M1" M2 [
+    "--architecture" "x86"
+    "-f" "${m2libc}/x86/linux/bootstrap.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${mescc-tools-src}/stringify.c"
+    "-f" "${mescc-tools-src}/blood-elf.c"
+    "--bootstrap-mode"
+    "-o" out
+  ];
+
+  blood-elf-0-0_M1 = runBareCommand "blood-elf-0-0.M1" catm [out "${m2libc}/x86/x86_defs.M1" "${m2libc}/x86/libc-core.M1" blood-elf-0_M1];
+  blood-elf-0_hex2 = runBareCommand "blood-elf-0.hex2" M0 [blood-elf-0-0_M1 out];
+  blood-elf-0-0_hex2 = runBareCommand "blood-elf-0-0.hex2" catm [out "${m2libc}/x86/ELF-x86.hex2" blood-elf-0_hex2];
+  blood-elf-0 = runBareCommand "blood-elf-0" hex2-0 [blood-elf-0-0_hex2 out];
+
+  # This is the last stage where the binaries will not have debug info
+  # and the last piece built that isn't part of the output binaries
+
+  #####################################
+  # Phase-7 Build M1-0 from C sources #
+  #####################################
+
+  M1-macro-0_M1 = runBareCommand "M1-macro-0.M1" M2 [
+    "--architecture" "x86"
+    "-f" "${m2libc}/x86/linux/bootstrap.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${mescc-tools-src}/stringify.c"
+    "-f" "${mescc-tools-src}/M1-macro.c"
+    "--bootstrap-mode"
+    "--debug"
+    "-o" out
+  ];
+
+  M1-macro-0-footer_M1 = runBareCommand "M1-macro-0-footer.M1" blood-elf-0 ["-f" M1-macro-0_M1 "--little-endian" "-o" out];
+  M1-macro-0-0_M1 = runBareCommand "M1-macro-0-0.M1" catm [out "${m2libc}/x86/x86_defs.M1" "${m2libc}/x86/libc-core.M1" M1-macro-0_M1 M1-macro-0-footer_M1];
+  M1-macro-0_hex2 = runBareCommand "M1-macro-0.hex2" M0 [M1-macro-0-0_M1 out];
+  M1-macro-0-0_hex2 = runBareCommand "M1-macro-0-0.hex2" catm [out "${m2libc}/x86/ELF-x86-debug.hex2" M1-macro-0_hex2];
+  M1-0 = runBareCommand "M1-0" hex2-0 [M1-macro-0-0_hex2 out];
+
+  # This is the last stage where catm will need to be used and the last stage where
+  # M0 is used, as we will being using it's much more powerful and cross-platform
+  # version with a bunch of extra goodies.
+
+  #######################################
+  # Phase-8 Build hex2-1 from C sources #
+  #######################################
+
+  hex2_linker-0_M1 = runBareCommand "hex2_linker-0.M1" M2 [
+    "--architecture" "x86"
+    "-f" "${m2libc}/sys/types.h"
+    "-f" "${m2libc}/stddef.h"
+    "-f" "${m2libc}/x86/linux/unistd.c"
+    "-f" "${m2libc}/x86/linux/fcntl.c"
+    "-f" "${m2libc}/fcntl.c"
+    "-f" "${m2libc}/x86/linux/sys/stat.c"
+    "-f" "${m2libc}/stdlib.c"
+    "-f" "${m2libc}/stdio.h"
+    "-f" "${m2libc}/stdio.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${mescc-tools-src}/hex2.h"
+    "-f" "${mescc-tools-src}/hex2_linker.c"
+    "-f" "${mescc-tools-src}/hex2_word.c"
+    "-f" "${mescc-tools-src}/hex2.c"
+    "--debug"
+    "-o" out
+  ];
+
+  hex2_linker-0-footer_M1 = runBareCommand "hex2_linker-0-footer.M1" blood-elf-0 ["-f" hex2_linker-0_M1 "--little-endian" "-o" out];
+
+  hex2_linker-0_hex2 = runBareCommand "hex2_linker-0.hex2" M1-0 [
+    "--architecture" "x86"
+    "--little-endian"
+    "-f" "${m2libc}/x86/x86_defs.M1"
+    "-f" "${m2libc}/x86/libc-full.M1"
+    "-f" hex2_linker-0_M1
+    "-f" hex2_linker-0-footer_M1
+    "-o" out
+  ];
+
+  hex2_linker-0-0_hex2 = runBareCommand "hex2_linker-0-0.hex2" catm [out "${m2libc}/x86/ELF-x86-debug.hex2" hex2_linker-0_hex2];
+
+  hex2-1 = runBareCommand "hex2-1" hex2-0 [hex2_linker-0-0_hex2 out];
+
+  # This is the last stage where we will be using the handwritten hex2 and instead
+  # be using the far more powerful, cross-platform version with a bunch more goodies
+
+  ###################################
+  # Phase-9 Build M1 from C sources #
+  ###################################
+
+  M1-macro-1_M1 = runBareCommand "M1-macro-1.M1" M2 [
+    "--architecture" "x86"
+    "-f" "${m2libc}/sys/types.h"
+    "-f" "${m2libc}/stddef.h"
+    "-f" "${m2libc}/x86/linux/fcntl.c"
+    "-f" "${m2libc}/fcntl.c"
+    "-f" "${m2libc}/x86/linux/unistd.c"
+    "-f" "${m2libc}/string.c"
+    "-f" "${m2libc}/stdlib.c"
+    "-f" "${m2libc}/stdio.h"
+    "-f" "${m2libc}/stdio.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${mescc-tools-src}/stringify.c"
+    "-f" "${mescc-tools-src}/M1-macro.c"
+    "--debug"
+    "-o" out
+  ];
+
+  M1-macro-1-footer_M1 = runBareCommand "M1-macro-1-footer.M1" blood-elf-0 ["-f" M1-macro-1_M1 "--little-endian" "-o" out];
+
+  M1-macro-1_hex2 = runBareCommand "M1-macro-1.hex2" M1-0 [
+    "--architecture" "x86"
+    "--little-endian"
+    "-f" "${m2libc}/x86/x86_defs.M1"
+    "-f" "${m2libc}/x86/libc-full.M1"
+    "-f" M1-macro-1_M1
+    "-f" M1-macro-1-footer_M1
+    "-o" out
+  ];
+
+  M1 = runBareCommand "M1" hex2-1 [
+    "--architecture" "x86"
+    "--little-endian"
+    "--base-address" "0x8048000"
+    "-f" "${m2libc}/x86/ELF-x86-debug.hex2"
+    "-f" M1-macro-1_hex2
+    "-o" out
+  ];
+
+  ######################################
+  # Phase-10 Build hex2 from C sources #
+  ######################################
+
+  hex2_linker-2_M1 = runBareCommand "hex2_linker-2.M1" M2 [
+    "--architecture" "x86"
+    "-f" "${m2libc}/sys/types.h"
+    "-f" "${m2libc}/stddef.h"
+    "-f" "${m2libc}/x86/linux/unistd.c"
+    "-f" "${m2libc}/x86/linux/fcntl.c"
+    "-f" "${m2libc}/fcntl.c"
+    "-f" "${m2libc}/x86/linux/sys/stat.c"
+    "-f" "${m2libc}/stdlib.c"
+    "-f" "${m2libc}/stdio.h"
+    "-f" "${m2libc}/stdio.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${mescc-tools-src}/hex2.h"
+    "-f" "${mescc-tools-src}/hex2_linker.c"
+    "-f" "${mescc-tools-src}/hex2_word.c"
+    "-f" "${mescc-tools-src}/hex2.c"
+    "--debug"
+    "-o" out
+  ];
+
+  hex2_linker-2-footer_M1 = runBareCommand "hex2_linker-2-footer.M1" blood-elf-0 ["-f" hex2_linker-2_M1 "--little-endian" "-o" out];
+
+  hex2_linker-2_hex2 = runBareCommand "hex2_linker-2.hex2" M1 [
+    "--architecture" "x86"
+    "--little-endian"
+    "-f" "${m2libc}/x86/x86_defs.M1"
+    "-f" "${m2libc}/x86/libc-full.M1"
+    "-f" hex2_linker-2_M1
+    "-f" hex2_linker-2-footer_M1
+    "-o" out
+  ];
+
+  hex2 = runBareCommand "hex2" hex2-1 [
+    "--architecture" "x86"
+    "--little-endian"
+    "--base-address" "0x8048000"
+    "-f" "${m2libc}/x86/ELF-x86-debug.hex2"
+    "-f" hex2_linker-2_hex2
+    "-o" out
+  ];
+
+  ######################################
+  # Phase-11 Build kaem from C sources #
+  ######################################
+
+  kaem_M1 = runBareCommand "kaem.M1" M2 [
+    "--architecture" "x86"
+    "-f" "${m2libc}/sys/types.h"
+    "-f" "${m2libc}/stddef.h"
+    "-f" "${m2libc}/string.c"
+    "-f" "${m2libc}/x86/linux/unistd.c"
+    "-f" "${m2libc}/x86/linux/fcntl.c"
+    "-f" "${m2libc}/fcntl.c"
+    "-f" "${m2libc}/stdlib.c"
+    "-f" "${m2libc}/stdio.h"
+    "-f" "${m2libc}/stdio.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${mescc-tools-src}/Kaem/kaem.h"
+    "-f" "${mescc-tools-src}/Kaem/variable.c"
+    "-f" "${mescc-tools-src}/Kaem/kaem_globals.c"
+    "-f" "${mescc-tools-src}/Kaem/kaem.c"
+    "--debug"
+    "-o" out
+  ];
+
+  kaem-footer_M1 = runBareCommand "kaem-footer.M1" blood-elf-0 ["-f" kaem_M1 "--little-endian" "-o" out];
+
+  kaem_hex2 = runBareCommand "kaem.hex2" M1 [
+    "--architecture" "x86"
+    "--little-endian"
+    "-f" "${m2libc}/x86/x86_defs.M1"
+    "-f" "${m2libc}/x86/libc-full.M1"
+    "-f" kaem_M1
+    "-f" kaem-footer_M1
+    "-o" out
+  ];
+
+  kaem-unwrapped = runBareCommand "kaem-unwrapped" hex2 [
+    "--architecture" "x86"
+    "--little-endian"
+    "-f" "${m2libc}/x86/ELF-x86-debug.hex2"
+    "-f" kaem_hex2
+    "--base-address" "0x8048000"
+    "-o" out
+  ];
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
new file mode 100644
index 000000000000..8b013d30b20f
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
@@ -0,0 +1,63 @@
+{ lib
+, system
+, mkKaemDerivation0
+, kaem
+, mescc-tools
+, mescc-tools-extra
+}:
+
+rec {
+  writeTextFile =
+    { name # the name of the derivation
+    , text
+    , executable ? false # run chmod +x ?
+    , destination ? ""   # relative path appended to $out eg "/bin/foo"
+    , allowSubstitutes ? false
+    , preferLocalBuild ? true
+    }:
+    mkKaemDerivation0 {
+      inherit name text executable allowSubstitutes preferLocalBuild;
+      passAsFile = [ "text" ];
+
+      PATH = lib.makeBinPath [ mescc-tools-extra ];
+      script = builtins.toFile "write-text-file.kaem" ''
+        target=''${out}${destination}
+        if match x${if builtins.dirOf destination == "" then "0" else "1"} x1; then
+          mkdir -p ''${out}${builtins.dirOf destination}
+        fi
+        cp ''${textPath} ''${target}
+        if match x''${executable} x1; then
+          chmod 555 ''${target}
+        fi
+      '';
+    };
+
+  writeText = name: text: writeTextFile {inherit name text;};
+
+  mkKaemDerivation = args@{
+    pname ? null,
+    version ? null,
+    name ? null,
+    buildPhase,
+    buildInputs ? [],
+    ...
+  }:
+    assert name == null -> pname != null && version != null;
+    let
+      rname = if name != null then name else "${pname}-${version}";
+    in
+    derivation ({
+      inherit system;
+      name = rname;
+
+      builder = "${kaem}/bin/kaem";
+      args = [
+        "--verbose"
+        "--strict"
+        "--file"
+        (writeText "${rname}-builder" buildPhase)
+      ];
+
+      PATH = lib.makeBinPath (buildInputs ++ [ kaem mescc-tools mescc-tools-extra ]);
+    } // (builtins.removeAttrs args [ "pname" "version" "name" "buildPhase" "buildInputs" ]));
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
new file mode 100644
index 000000000000..872295a74072
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
@@ -0,0 +1,160 @@
+# Bootstrappable TCC is a fork from mainline TCC development
+# that can be compiled by MesCC
+
+{ lib
+, mkKaemDerivation
+, fetchurl
+, mes
+, buildTinyccN
+, unified-libc
+}:
+let
+  version = "unstable-2023-04-20";
+  src = builtins.fetchTarball {
+    url = "https://gitlab.com/janneke/tinycc/-/archive/80114c4da6b17fbaabb399cc29f427e368309bc8/tinycc-80114c4da6b17fbaabb399cc29f427e368309bc8.tar.gz";
+    sha256 = "1xhn5qgph32dlxp3fkl4d78f21hvlb2r5dpxvh295x8spkbmbrwp";
+  };
+
+  mes-tcc = mkKaemDerivation rec {
+    pname = "mes-tcc";
+    version = "0.9.27";
+
+    buildPhase = ''
+      # Create config.h
+      catm config.h
+
+      ${mes}/bin/mes --no-auto-compile -e main ${mes}/bin/mescc.scm -- \
+        -S \
+        -o tcc.s \
+        -I . \
+        -D BOOTSTRAP=1 \
+        -I ${src} \
+        -D TCC_TARGET_I386=1 \
+        -D inline= \
+        -D CONFIG_TCCDIR=\"''${out}/lib\" \
+        -D CONFIG_SYSROOT=\"\" \
+        -D CONFIG_TCC_CRTPREFIX=\"''${out}/lib\" \
+        -D CONFIG_TCC_ELFINTERP=\"/mes/loader\" \
+        -D CONFIG_TCC_SYSINCLUDEPATHS=\"${mes}${mes.mesPrefix}/include\" \
+        -D TCC_LIBGCC=\"${mes}${mes.mesPrefix}/lib/x86-mes/libc.a\" \
+        -D CONFIG_TCC_LIBTCC1_MES=0 \
+        -D CONFIG_TCCBOOT=1 \
+        -D CONFIG_TCC_STATIC=1 \
+        -D CONFIG_USE_LIBGCC=1 \
+        -D TCC_MES_LIBC=1 \
+        -D TCC_VERSION=\"${version}\" \
+        -D ONE_SOURCE=1 \
+        ${src}/tcc.c
+
+      mkdir -p ''${out}/bin
+      ${mes}/bin/mes --no-auto-compile -e main ${mes}/bin/mescc.scm -- \
+        -l c+tcc \
+        -o ''${out}/bin/tcc \
+        tcc.s
+
+      # Quick test
+      ''${out}/bin/tcc -version
+
+      # Recompile the mes C library
+      mkdir -p ''${out}/lib
+      cd ${mes}${mes.mesPrefix}
+
+      # crt1.o
+      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crt1.o lib/linux/x86-mes-gcc/crt1.c
+
+      # crtn.o
+      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crtn.o lib/linux/x86-mes-gcc/crtn.c
+
+      # crti.o
+      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crti.o lib/linux/x86-mes-gcc/crti.c
+
+      # libc+gcc.a
+      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/unified-libc.o ${unified-libc}
+      ''${out}/bin/tcc -ar cr ''${out}/lib/libc.a ''${TMPDIR}/unified-libc.o
+
+      # libtcc1.a
+      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/libtcc1.o lib/libtcc1.c
+      ''${out}/bin/tcc -ar cr ''${out}/lib/libtcc1.a ''${TMPDIR}/libtcc1.o
+
+      # libgetopt.a
+      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/getopt.o lib/posix/getopt.c
+      ''${out}/bin/tcc -ar cr ''${out}/lib/libgetopt.a ''${TMPDIR}/getopt.o
+    '';
+  };
+
+  boot0-tcc = buildTinyccN {
+    pname = "boot0-tcc";
+    inherit src version;
+    prev = mes-tcc;
+    buildOptions = [
+      "-D HAVE_LONG_LONG_STUB=1"
+      "-D HAVE_SETJMP=1"
+    ];
+    libtccBuildOptions = [
+      "-D HAVE_LONG_LONG_STUB=1"
+    ];
+  };
+
+  boot1-tcc = buildTinyccN {
+    pname = "boot1-tcc";
+    inherit src version;
+    prev = boot0-tcc;
+    buildOptions = [
+      "-D HAVE_BITFIELD=1"
+      "-D HAVE_LONG_LONG=1"
+      "-D HAVE_SETJMP=1"
+    ];
+    libtccBuildOptions = [
+      "-D HAVE_LONG_LONG=1"
+    ];
+  };
+
+  boot2-tcc = buildTinyccN {
+    pname = "boot2-tcc";
+    inherit src version;
+    prev = boot1-tcc;
+    buildOptions = [
+      "-D HAVE_BITFIELD=1"
+      "-D HAVE_FLOAT_STUB=1"
+      "-D HAVE_LONG_LONG=1"
+      "-D HAVE_SETJMP=1"
+    ];
+    libtccBuildOptions = [
+      "-D HAVE_FLOAT_STUB=1"
+      "-D HAVE_LONG_LONG=1"
+    ];
+  };
+
+  boot3-tcc = buildTinyccN {
+    pname = "boot3-tcc";
+    inherit src version;
+    prev = boot2-tcc;
+    buildOptions = [
+      "-D HAVE_BITFIELD=1"
+      "-D HAVE_FLOAT=1"
+      "-D HAVE_LONG_LONG=1"
+      "-D HAVE_SETJMP=1"
+    ];
+    libtccBuildOptions = [
+      "-D HAVE_FLOAT=1"
+      "-D HAVE_LONG_LONG=1"
+    ];
+  };
+
+  boot4-tcc = buildTinyccN {
+    pname = "boot4-tcc";
+    inherit src version;
+    prev = boot3-tcc;
+    buildOptions = [
+      "-D HAVE_BITFIELD=1"
+      "-D HAVE_FLOAT=1"
+      "-D HAVE_LONG_LONG=1"
+      "-D HAVE_SETJMP=1"
+    ];
+    libtccBuildOptions = [
+      "-D HAVE_FLOAT=1"
+      "-D HAVE_LONG_LONG=1"
+    ];
+  };
+in
+boot4-tcc
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/default.nix
new file mode 100644
index 000000000000..f7e8bf7d2f8f
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/default.nix
@@ -0,0 +1,138 @@
+{ lib
+, mkKaemDerivation
+, fetchurl
+, callPackage
+, mes
+}:
+let
+  version = "unstable-2023-04-20";
+  src = builtins.fetchTarball {
+    url = "https://repo.or.cz/tinycc.git/snapshot/86f3d8e33105435946383aee52487b5ddf918140.tar.gz";
+    sha256 = "009xvbiskg2ims2xag8w78yksnrqpm33asq5arxaph05hd59yss0";
+  };
+
+  unified-libc = mkKaemDerivation {
+    name = "mes-unified-libc.c";
+    buildPhase = ''
+      cd ${mes}${mes.mesPrefix}/lib
+      catm ''${out} ctype/isalnum.c ctype/isalpha.c ctype/isascii.c ctype/iscntrl.c ctype/isdigit.c ctype/isgraph.c ctype/islower.c ctype/isnumber.c ctype/isprint.c ctype/ispunct.c ctype/isspace.c ctype/isupper.c ctype/isxdigit.c ctype/tolower.c ctype/toupper.c dirent/closedir.c dirent/__getdirentries.c dirent/opendir.c dirent/readdir.c linux/access.c linux/brk.c linux/chdir.c linux/chmod.c linux/clock_gettime.c linux/close.c linux/dup2.c linux/dup.c linux/execve.c linux/fcntl.c linux/fork.c linux/fsync.c linux/fstat.c linux/_getcwd.c linux/getdents.c linux/getegid.c linux/geteuid.c linux/getgid.c linux/getpid.c linux/getppid.c linux/getrusage.c linux/gettimeofday.c linux/getuid.c linux/ioctl.c linux/ioctl3.c linux/kill.c linux/link.c linux/lseek.c linux/lstat.c linux/malloc.c linux/mkdir.c linux/mknod.c linux/nanosleep.c linux/_open3.c linux/pipe.c linux/_read.c linux/readlink.c linux/rename.c linux/rmdir.c linux/setgid.c linux/settimer.c linux/setuid.c linux/signal.c linux/sigprogmask.c linux/symlink.c linux/stat.c linux/time.c linux/unlink.c linux/waitpid.c linux/x86-mes-gcc/_exit.c linux/x86-mes-gcc/syscall.c linux/x86-mes-gcc/_write.c math/ceil.c math/fabs.c math/floor.c mes/abtod.c mes/abtol.c mes/__assert_fail.c mes/assert_msg.c mes/__buffered_read.c mes/cast.c mes/dtoab.c mes/eputc.c mes/eputs.c mes/fdgetc.c mes/fdgets.c mes/fdputc.c mes/fdputs.c mes/fdungetc.c mes/globals.c mes/itoa.c mes/ltoab.c mes/ltoa.c mes/__mes_debug.c mes/mes_open.c mes/ntoab.c mes/oputc.c mes/oputs.c mes/search-path.c mes/ultoa.c mes/utoa.c posix/alarm.c posix/buffered-read.c posix/execl.c posix/execlp.c posix/execv.c posix/execvp.c posix/getcwd.c posix/getenv.c posix/isatty.c posix/mktemp.c posix/open.c posix/raise.c posix/sbrk.c posix/setenv.c posix/sleep.c posix/unsetenv.c posix/wait.c posix/write.c stdio/clearerr.c stdio/fclose.c stdio/fdopen.c stdio/feof.c stdio/ferror.c stdio/fflush.c stdio/fgetc.c stdio/fgets.c stdio/fileno.c stdio/fopen.c stdio/fprintf.c stdio/fputc.c stdio/fputs.c stdio/fread.c stdio/freopen.c stdio/fscanf.c stdio/fseek.c stdio/ftell.c stdio/fwrite.c stdio/getc.c stdio/getchar.c stdio/perror.c stdio/printf.c stdio/putc.c stdio/putchar.c stdio/remove.c stdio/snprintf.c stdio/sprintf.c stdio/sscanf.c stdio/ungetc.c stdio/vfprintf.c stdio/vfscanf.c stdio/vprintf.c stdio/vsnprintf.c stdio/vsprintf.c stdio/vsscanf.c stdlib/abort.c stdlib/abs.c stdlib/alloca.c stdlib/atexit.c stdlib/atof.c stdlib/atoi.c stdlib/atol.c stdlib/calloc.c stdlib/__exit.c stdlib/exit.c stdlib/free.c stdlib/mbstowcs.c stdlib/puts.c stdlib/qsort.c stdlib/realloc.c stdlib/strtod.c stdlib/strtof.c stdlib/strtol.c stdlib/strtold.c stdlib/strtoll.c stdlib/strtoul.c stdlib/strtoull.c string/bcmp.c string/bcopy.c string/bzero.c string/index.c string/memchr.c string/memcmp.c string/memcpy.c string/memmem.c string/memmove.c string/memset.c string/rindex.c string/strcat.c string/strchr.c string/strcmp.c string/strcpy.c string/strcspn.c string/strdup.c string/strerror.c string/strlen.c string/strlwr.c string/strncat.c string/strncmp.c string/strncpy.c string/strpbrk.c string/strrchr.c string/strspn.c string/strstr.c string/strupr.c stub/atan2.c stub/bsearch.c stub/chown.c stub/__cleanup.c stub/cos.c stub/ctime.c stub/exp.c stub/fpurge.c stub/freadahead.c stub/frexp.c stub/getgrgid.c stub/getgrnam.c stub/getlogin.c stub/getpgid.c stub/getpgrp.c stub/getpwnam.c stub/getpwuid.c stub/gmtime.c stub/ldexp.c stub/localtime.c stub/log.c stub/mktime.c stub/modf.c stub/mprotect.c stub/pclose.c stub/popen.c stub/pow.c stub/rand.c stub/rewind.c stub/setbuf.c stub/setgrent.c stub/setlocale.c stub/setvbuf.c stub/sigaction.c stub/sigaddset.c stub/sigblock.c stub/sigdelset.c stub/sigemptyset.c stub/sigsetmask.c stub/sin.c stub/sys_siglist.c stub/system.c stub/sqrt.c stub/strftime.c stub/times.c stub/ttyname.c stub/umask.c stub/utime.c x86-mes-gcc/setjmp.c
+    '';
+  };
+
+  buildTinyccN = {
+    pname,
+    src,
+    version,
+    prev,
+    buildOptions,
+    libtccBuildOptions,
+  }:
+    let
+      options = lib.strings.concatStringsSep " " buildOptions;
+      libtccOptions = lib.strings.concatStringsSep " " libtccBuildOptions;
+    in
+    mkKaemDerivation {
+      inherit pname version;
+      buildPhase = ''
+        catm config.h
+        mkdir -p ''${out}/bin ''${out}/lib
+        ${prev}/bin/tcc \
+          -g \
+          -v \
+          -static \
+          -o ''${out}/bin/tcc \
+          -D BOOTSTRAP=1 \
+          ${options} \
+          -I . \
+          -I ${src} \
+          -D TCC_TARGET_I386=1 \
+          -D CONFIG_TCCDIR=\"''${out}/lib\" \
+          -D CONFIG_TCC_CRTPREFIX=\"''${out}/lib\" \
+          -D CONFIG_TCC_ELFINTERP=\"\" \
+          -D CONFIG_TCC_LIBPATHS=\"''${out}/lib\" \
+          -D CONFIG_TCC_SYSINCLUDEPATHS=\"${mes}${mes.mesPrefix}/include:${src}/include\" \
+          -D TCC_LIBGCC=\"libc.a\" \
+          -D TCC_LIBTCC1=\"libtcc1.a\" \
+          -D CONFIG_TCCBOOT=1 \
+          -D CONFIG_TCC_STATIC=1 \
+          -D CONFIG_USE_LIBGCC=1 \
+          -D TCC_MES_LIBC=1 \
+          -D TCC_VERSION=\"${version}\" \
+          -D ONE_SOURCE=1 \
+          -L ${prev}/lib \
+          ${src}/tcc.c
+
+        ''${out}/bin/tcc -v
+
+        cd ${mes}${mes.mesPrefix}
+        # Recompile libc: crt{1,n,i}, libtcc.a, libc.a, libgetopt.a
+        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crt1.o lib/linux/x86-mes-gcc/crt1.c
+        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crtn.o lib/linux/x86-mes-gcc/crtn.c
+        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crti.o lib/linux/x86-mes-gcc/crti.c
+        ''${out}/bin/tcc -c -D TCC_TARGET_I386=1 ${libtccOptions} -o ''${TMPDIR}/libtcc1.o ${src}/lib/libtcc1.c
+        ''${out}/bin/tcc -ar cr ''${out}/lib/libtcc1.a ''${TMPDIR}/libtcc1.o
+        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/unified-libc.o ${unified-libc}
+        ''${out}/bin/tcc -ar cr ''${out}/lib/libc.a ''${TMPDIR}/unified-libc.o
+        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/getopt.o lib/posix/getopt.c
+        ''${out}/bin/tcc -ar cr ''${out}/lib/libgetopt.a ''${TMPDIR}/getopt.o
+      '';
+    };
+
+  boot4-tcc = callPackage ./bootstrappable.nix { inherit buildTinyccN unified-libc; };
+
+  tccdefs = mkKaemDerivation {
+    pname = "tccdefs";
+    inherit version;
+    buildPhase = ''
+      mkdir ''${out}
+      ${boot4-tcc}/bin/tcc -static -DC2STR -o c2str ${src}/conftest.c
+      ./c2str ${src}/include/tccdefs.h ''${out}/tccdefs_.h
+    '';
+  };
+
+  boot5-tcc = buildTinyccN {
+    pname = "boot5-tcc";
+    inherit src version;
+    prev = boot4-tcc;
+    buildOptions = [
+      "-D HAVE_BITFIELD=1"
+      "-D HAVE_FLOAT=1"
+      "-D HAVE_LONG_LONG=1"
+      "-D HAVE_SETJMP=1"
+      "-D CONFIG_TCC_PREDEFS=1"
+      "-I ${tccdefs}"
+      "-D CONFIG_TCC_SEMLOCK=0"
+    ];
+    libtccBuildOptions = [
+      "-D HAVE_FLOAT=1"
+      "-D HAVE_LONG_LONG=1"
+      "-D CONFIG_TCC_PREDEFS=1"
+      "-I ${tccdefs}"
+      "-D CONFIG_TCC_SEMLOCK=0"
+    ];
+  };
+
+  tinycc-with-mes-libc = buildTinyccN {
+    pname = "tinycc-with-mes-libc";
+    inherit src version;
+    prev = boot5-tcc;
+    buildOptions = [
+      "-std=c99"
+      "-D HAVE_BITFIELD=1"
+      "-D HAVE_FLOAT=1"
+      "-D HAVE_LONG_LONG=1"
+      "-D HAVE_SETJMP=1"
+      "-D CONFIG_TCC_PREDEFS=1"
+      "-I ${tccdefs}"
+      "-D CONFIG_TCC_SEMLOCK=0"
+    ];
+    libtccBuildOptions = [
+      "-D HAVE_FLOAT=1"
+      "-D HAVE_LONG_LONG=1"
+      "-D CONFIG_TCC_PREDEFS=1"
+      "-I ${tccdefs}"
+      "-D CONFIG_TCC_SEMLOCK=0"
+    ];
+  };
+in
+tinycc-with-mes-libc
diff --git a/pkgs/os-specific/linux/trusting-trust/default.nix b/pkgs/os-specific/linux/trusting-trust/default.nix
deleted file mode 100644
index 24b9f735f949..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ lib
-, newScope
-, system
-}:
-
-lib.makeScope newScope (self: with self; {
-  callPackage = self.callPackage;
-
-  fetchurl = import ../../../build-support/fetchurl/boot.nix {
-    inherit system;
-  };
-
-  inherit (callPackage ./stage0-posix { }) kaem mkKaemDerivation m2libc mescc-tools mescc-tools-extra writeTextFile writeText;
-
-  mes = callPackage ./mes { };
-
-  tinycc-with-mes-libc = callPackage ./tinycc/default.nix { };
-})
diff --git a/pkgs/os-specific/linux/trusting-trust/mes/config.h b/pkgs/os-specific/linux/trusting-trust/mes/config.h
deleted file mode 100644
index 6501827d12ce..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/mes/config.h
+++ /dev/null
@@ -1,2 +0,0 @@
-#undef SYSTEM_LIBC
-#define MES_VERSION "@VERSION@"
\ No newline at end of file
diff --git a/pkgs/os-specific/linux/trusting-trust/mes/default.nix b/pkgs/os-specific/linux/trusting-trust/mes/default.nix
deleted file mode 100644
index 3e04cc54c1c5..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/mes/default.nix
+++ /dev/null
@@ -1,297 +0,0 @@
-{ mkKaemDerivation
-, fetchurl
-, writeText
-, m2libc
-, mescc-tools
-}:
-let
-  version = "0.24.2";
-  ARCH = "x86";
-
-  src = fetchurl {
-    url = "mirror://gnu/mes/mes-${version}.tar.gz";
-    sha256 = "0vp8v88zszh1imm3dvdfi3m8cywshdj7xcrsq4cgmss69s2y1nkx";
-  };
-
-  nyaccVersion = "1.00.2";
-  nyaccModules = builtins.fetchTarball {
-    url = "http://download.savannah.nongnu.org/releases/nyacc/nyacc-${nyaccVersion}.tar.gz";
-    sha256 = "06rg6pn4k8smyydwls1abc9h702cri3z65ac9gvc4rxxklpynslk";
-  };
-in
-(mkKaemDerivation {
-  pname = "mes";
-  inherit version;
-
-  # Adapted from https://github.com/fosslinux/live-bootstrap/blob/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/mes-0.24.2/mes-0.24.2.kaem
-  buildPhase = ''
-    # Unpack source
-    ungz --file ${src} --output mes.tar
-    mkdir ''${out} ''${out}/bin ''${out}/share
-    cd ''${out}/share
-    untar --non-strict --file ''${NIX_BUILD_TOP}/mes.tar # ignore symlinks
-
-    MES_PREFIX=''${out}/share/mes-${version}
-    LIBDIR=''${MES_PREFIX}/lib
-
-    cd ''${MES_PREFIX}
-
-    cp ${./config.h} include/mes/config.h
-    replace --file include/mes/config.h --output include/mes/config.h --match-on @VERSION@ --replace-with ${version}
-
-    mkdir include/arch
-    cp include/linux/x86/syscall.h include/arch/syscall.h
-    cp include/linux/x86/kernel-stat.h include/arch/kernel-stat.h
-
-    # Remove pregenerated files
-    rm mes/module/mes/psyntax.pp mes/module/mes/psyntax.pp.header
-
-    # These files are symlinked in the repo
-    cp mes/module/srfi/srfi-9-struct.mes mes/module/srfi/srfi-9.mes
-    cp mes/module/srfi/srfi-9/gnu-struct.mes mes/module/srfi/srfi-9/gnu.mes
-
-    # Fixes to support newer M2-Planet
-    catm x86_defs.M1 ${m2libc}/x86/x86_defs.M1 lib/m2/x86/x86_defs.M1
-    cp x86_defs.M1 lib/m2/x86/x86_defs.M1
-    rm x86_defs.M1
-
-    # Remove environment impurities
-    __GUILE_LOAD_PATH="\"''${MES_PREFIX}/mes/module:''${MES_PREFIX}/module:${nyaccModules}/module\""
-    boot0_scm=mes/module/mes/boot-0.scm
-    guile_mes=mes/module/mes/guile.mes
-    replace --file ''${boot0_scm} --output ''${boot0_scm} --match-on "(getenv \"GUILE_LOAD_PATH\")" --replace-with ''${__GUILE_LOAD_PATH}
-    replace --file ''${guile_mes} --output ''${guile_mes} --match-on "(getenv \"GUILE_LOAD_PATH\")" --replace-with ''${__GUILE_LOAD_PATH}
-
-    module_mescc_scm=module/mescc/mescc.scm
-    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"M1\")" --replace-with "\"${mescc-tools}/bin/M1\""
-    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"HEX2\")" --replace-with "\"${mescc-tools}/bin/hex2\""
-    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"BLOOD_ELF\")" --replace-with "\"${mescc-tools}/bin/blood-elf\""
-    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"srcdest\")" --replace-with "\"''${MES_PREFIX}\""
-
-    mes_c=src/mes.c
-    replace --file ''${mes_c} --output ''${mes_c} --match-on "getenv (\"MES_PREFIX\")" --replace-with "\"''${MES_PREFIX}\""
-    replace --file ''${mes_c} --output ''${mes_c} --match-on "getenv (\"srcdest\")" --replace-with "\"''${MES_PREFIX}\""
-
-    gc_c=src/gc.c
-    replace --file ''${gc_c} --output ''${gc_c} --match-on "getenv (\"MES_ARENA\")" --replace-with "\"100000000\""
-    replace --file ''${gc_c} --output ''${gc_c} --match-on "getenv (\"MES_MAX_ARENA\")" --replace-with "\"100000000\""
-    replace --file ''${gc_c} --output ''${gc_c} --match-on "getenv (\"MES_STACK\")" --replace-with "\"6000000\""
-
-    # Create mescc.scm
-    mescc_in=scripts/mescc.scm.in
-    replace --file ''${mescc_in} --output ''${mescc_in} --match-on "(getenv \"MES_PREFIX\")" --replace-with "\"''${MES_PREFIX}\""
-    replace --file ''${mescc_in} --output ''${mescc_in} --match-on "(getenv \"includedir\")" --replace-with "\"''${MES_PREFIX}/include\""
-    replace --file ''${mescc_in} --output ''${mescc_in} --match-on "(getenv \"libdir\")" --replace-with "\"''${MES_PREFIX}/lib\""
-    replace --file ''${mescc_in} --output ''${mescc_in} --match-on @prefix@ --replace-with ''${MES_PREFIX}
-    replace --file ''${mescc_in} --output ''${mescc_in} --match-on @VERSION@ --replace-with ${version}
-    replace --file ''${mescc_in} --output ''${mescc_in} --match-on @mes_cpu@ --replace-with ${ARCH}
-    replace --file ''${mescc_in} --output ''${mescc_in} --match-on @mes_kernel@ --replace-with linux
-    cp ''${mescc_in} ''${out}/bin/mescc.scm
-    chmod 555 ''${out}/bin/mescc.scm
-
-    # Build mes-m2
-    mes_cpu=${ARCH}
-    stage0_cpu=${ARCH}
-    kaem --verbose --strict --file kaem.run
-    cp bin/mes-m2 ''${out}/bin/mes-m2
-    chmod 555 ''${out}/bin/mes-m2
-
-
-    # Recompile Mes and Mes C library using mes-m2 bootstrapped Mes
-    cd ''${NIX_BUILD_TOP}
-    alias mescc="''${out}/bin/mes-m2 -e main ''${out}/bin/mescc.scm -D HAVE_CONFIG_H=1 -I ''${MES_PREFIX}/include -I ''${MES_PREFIX}/include/linux/x86 -c"
-
-    # Start with crt1.o
-    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/crt1.c
-
-    # Now for libc-mini.a
-    mescc ''${MES_PREFIX}/lib/mes/eputs.c
-    mescc ''${MES_PREFIX}/lib/mes/oputs.c
-    mescc ''${MES_PREFIX}/lib/mes/globals.c
-    mescc ''${MES_PREFIX}/lib/stdlib/exit.c
-    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/_exit.c
-    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/_write.c
-    mescc ''${MES_PREFIX}/lib/stdlib/puts.c
-    mescc ''${MES_PREFIX}/lib/string/strlen.c
-    mescc ''${MES_PREFIX}/lib/mes/mini-write.c
-    catm libc-mini.a eputs.o oputs.o globals.o exit.o _exit.o _write.o puts.o strlen.o mini-write.o
-    catm libc-mini.s eputs.s oputs.s globals.s exit.s _exit.s _write.s puts.s strlen.s mini-write.s
-
-    # libmescc.a
-    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/syscall-internal.c
-    catm libmescc.a globals.o syscall-internal.o
-    catm libmescc.s globals.s syscall-internal.s
-
-    # libc.a
-    mescc ''${MES_PREFIX}/lib/ctype/isnumber.c
-    mescc ''${MES_PREFIX}/lib/mes/abtol.c
-    mescc ''${MES_PREFIX}/lib/mes/cast.c
-    mescc ''${MES_PREFIX}/lib/mes/eputc.c
-    mescc ''${MES_PREFIX}/lib/mes/fdgetc.c
-    mescc ''${MES_PREFIX}/lib/mes/fdputc.c
-    mescc ''${MES_PREFIX}/lib/mes/fdputs.c
-    mescc ''${MES_PREFIX}/lib/mes/fdungetc.c
-    mescc ''${MES_PREFIX}/lib/mes/itoa.c
-    mescc ''${MES_PREFIX}/lib/mes/ltoa.c
-    mescc ''${MES_PREFIX}/lib/mes/ltoab.c
-    mescc ''${MES_PREFIX}/lib/mes/mes_open.c
-    mescc ''${MES_PREFIX}/lib/mes/ntoab.c
-    mescc ''${MES_PREFIX}/lib/mes/oputc.c
-    mescc ''${MES_PREFIX}/lib/mes/ultoa.c
-    mescc ''${MES_PREFIX}/lib/mes/utoa.c
-    mescc ''${MES_PREFIX}/lib/ctype/isdigit.c
-    mescc ''${MES_PREFIX}/lib/ctype/isspace.c
-    mescc ''${MES_PREFIX}/lib/ctype/isxdigit.c
-    mescc ''${MES_PREFIX}/lib/mes/assert_msg.c
-    mescc ''${MES_PREFIX}/lib/posix/write.c
-    mescc ''${MES_PREFIX}/lib/stdlib/atoi.c
-    mescc ''${MES_PREFIX}/lib/linux/lseek.c
-    mescc ''${MES_PREFIX}/lib/mes/__assert_fail.c
-    mescc ''${MES_PREFIX}/lib/mes/__buffered_read.c
-    mescc ''${MES_PREFIX}/lib/mes/__mes_debug.c
-    mescc ''${MES_PREFIX}/lib/posix/execv.c
-    mescc ''${MES_PREFIX}/lib/posix/getcwd.c
-    mescc ''${MES_PREFIX}/lib/posix/getenv.c
-    mescc ''${MES_PREFIX}/lib/posix/isatty.c
-    mescc ''${MES_PREFIX}/lib/posix/open.c
-    mescc ''${MES_PREFIX}/lib/posix/buffered-read.c
-    mescc ''${MES_PREFIX}/lib/posix/setenv.c
-    mescc ''${MES_PREFIX}/lib/posix/wait.c
-    mescc ''${MES_PREFIX}/lib/stdio/fgetc.c
-    mescc ''${MES_PREFIX}/lib/stdio/fputc.c
-    mescc ''${MES_PREFIX}/lib/stdio/fputs.c
-    mescc ''${MES_PREFIX}/lib/stdio/getc.c
-    mescc ''${MES_PREFIX}/lib/stdio/getchar.c
-    mescc ''${MES_PREFIX}/lib/stdio/putc.c
-    mescc ''${MES_PREFIX}/lib/stdio/putchar.c
-    mescc ''${MES_PREFIX}/lib/stdio/ungetc.c
-    mescc ''${MES_PREFIX}/lib/stdlib/free.c
-    mescc ''${MES_PREFIX}/lib/stdlib/realloc.c
-    mescc ''${MES_PREFIX}/lib/string/memchr.c
-    mescc ''${MES_PREFIX}/lib/string/memcmp.c
-    mescc ''${MES_PREFIX}/lib/string/memcpy.c
-    mescc ''${MES_PREFIX}/lib/string/memmove.c
-    mescc ''${MES_PREFIX}/lib/string/memset.c
-    mescc ''${MES_PREFIX}/lib/string/strcmp.c
-    mescc ''${MES_PREFIX}/lib/string/strcpy.c
-    mescc ''${MES_PREFIX}/lib/string/strncmp.c
-    mescc ''${MES_PREFIX}/lib/posix/raise.c
-    mescc ''${MES_PREFIX}/lib/linux/access.c
-    mescc ''${MES_PREFIX}/lib/linux/brk.c
-    mescc ''${MES_PREFIX}/lib/linux/chmod.c
-    mescc ''${MES_PREFIX}/lib/linux/clock_gettime.c
-    mescc ''${MES_PREFIX}/lib/linux/dup.c
-    mescc ''${MES_PREFIX}/lib/linux/dup2.c
-    mescc ''${MES_PREFIX}/lib/linux/execve.c
-    mescc ''${MES_PREFIX}/lib/linux/fork.c
-    mescc ''${MES_PREFIX}/lib/linux/fsync.c
-    mescc ''${MES_PREFIX}/lib/linux/_getcwd.c
-    mescc ''${MES_PREFIX}/lib/linux/gettimeofday.c
-    mescc ''${MES_PREFIX}/lib/linux/ioctl3.c
-    mescc ''${MES_PREFIX}/lib/linux/malloc.c
-    mescc ''${MES_PREFIX}/lib/linux/_open3.c
-    mescc ''${MES_PREFIX}/lib/linux/_read.c
-    mescc ''${MES_PREFIX}/lib/linux/time.c
-    mescc ''${MES_PREFIX}/lib/linux/unlink.c
-    mescc ''${MES_PREFIX}/lib/linux/waitpid.c
-    mescc ''${MES_PREFIX}/lib/linux/x86-mes-mescc/syscall.c
-    mescc ''${MES_PREFIX}/lib/linux/getpid.c
-    mescc ''${MES_PREFIX}/lib/linux/kill.c
-    catm libc.a eputs.o oputs.o globals.o exit.o _exit.o _write.o puts.o strlen.o isnumber.o abtol.o cast.o eputc.o fdgetc.o fdputc.o fdputs.o fdungetc.o itoa.o ltoa.o ltoab.o mes_open.o ntoab.o oputc.o ultoa.o utoa.o isdigit.o isspace.o isxdigit.o assert_msg.o write.o atoi.o lseek.o __assert_fail.o __buffered_read.o __mes_debug.o execv.o getcwd.o getenv.o isatty.o open.o buffered-read.o setenv.o wait.o fgetc.o fputc.o fputs.o getc.o getchar.o putc.o putchar.o ungetc.o free.o malloc.o realloc.o memchr.o memcmp.o memcpy.o memmove.o memset.o strcmp.o strcpy.o strncmp.o raise.o access.o brk.o chmod.o clock_gettime.o dup.o dup2.o execve.o fork.o fsync.o _getcwd.o gettimeofday.o ioctl3.o _open3.o _read.o time.o unlink.o waitpid.o syscall.o getpid.o kill.o
-    catm libc.s eputs.s oputs.s globals.s exit.s _exit.s _write.s puts.s strlen.s isnumber.s abtol.s cast.s eputc.s fdgetc.s fdputc.s fdputs.s fdungetc.s itoa.s ltoa.s ltoab.s mes_open.s ntoab.s oputc.s ultoa.s utoa.s isdigit.s isspace.s isxdigit.s assert_msg.s write.s atoi.s lseek.s __assert_fail.s __buffered_read.s __mes_debug.s execv.s getcwd.s getenv.s isatty.s open.s buffered-read.s setenv.s wait.s fgetc.s fputc.s fputs.s getc.s getchar.s putc.s putchar.s ungetc.s free.s malloc.s realloc.s memchr.s memcmp.s memcpy.s memmove.s memset.s strcmp.s strcpy.s strncmp.s raise.s access.s brk.s chmod.s clock_gettime.s dup.s dup2.s execve.s fork.s fsync.s _getcwd.s gettimeofday.s ioctl3.s _open3.s _read.s time.s unlink.s waitpid.s syscall.s getpid.s kill.s
-
-    # libc+tcc.a
-    mescc ''${MES_PREFIX}/lib/ctype/islower.c
-    mescc ''${MES_PREFIX}/lib/ctype/isupper.c
-    mescc ''${MES_PREFIX}/lib/ctype/tolower.c
-    mescc ''${MES_PREFIX}/lib/ctype/toupper.c
-    mescc ''${MES_PREFIX}/lib/mes/abtod.c
-    mescc ''${MES_PREFIX}/lib/mes/dtoab.c
-    mescc ''${MES_PREFIX}/lib/mes/search-path.c
-    mescc ''${MES_PREFIX}/lib/posix/execvp.c
-    mescc ''${MES_PREFIX}/lib/stdio/fclose.c
-    mescc ''${MES_PREFIX}/lib/stdio/fdopen.c
-    mescc ''${MES_PREFIX}/lib/stdio/ferror.c
-    mescc ''${MES_PREFIX}/lib/stdio/fflush.c
-    mescc ''${MES_PREFIX}/lib/stdio/fopen.c
-    mescc ''${MES_PREFIX}/lib/stdio/fprintf.c
-    mescc ''${MES_PREFIX}/lib/stdio/fread.c
-    mescc ''${MES_PREFIX}/lib/stdio/fseek.c
-    mescc ''${MES_PREFIX}/lib/stdio/ftell.c
-    mescc ''${MES_PREFIX}/lib/stdio/fwrite.c
-    mescc ''${MES_PREFIX}/lib/stdio/printf.c
-    mescc ''${MES_PREFIX}/lib/stdio/remove.c
-    mescc ''${MES_PREFIX}/lib/stdio/snprintf.c
-    mescc ''${MES_PREFIX}/lib/stdio/sprintf.c
-    mescc ''${MES_PREFIX}/lib/stdio/sscanf.c
-    mescc ''${MES_PREFIX}/lib/stdio/vfprintf.c
-    mescc ''${MES_PREFIX}/lib/stdio/vprintf.c
-    mescc ''${MES_PREFIX}/lib/stdio/vsnprintf.c
-    mescc ''${MES_PREFIX}/lib/stdio/vsprintf.c
-    mescc ''${MES_PREFIX}/lib/stdio/vsscanf.c
-    mescc ''${MES_PREFIX}/lib/stdlib/calloc.c
-    mescc ''${MES_PREFIX}/lib/stdlib/qsort.c
-    mescc ''${MES_PREFIX}/lib/stdlib/strtod.c
-    mescc ''${MES_PREFIX}/lib/stdlib/strtof.c
-    mescc ''${MES_PREFIX}/lib/stdlib/strtol.c
-    mescc ''${MES_PREFIX}/lib/stdlib/strtold.c
-    mescc ''${MES_PREFIX}/lib/stdlib/strtoll.c
-    mescc ''${MES_PREFIX}/lib/stdlib/strtoul.c
-    mescc ''${MES_PREFIX}/lib/stdlib/strtoull.c
-    mescc ''${MES_PREFIX}/lib/string/memmem.c
-    mescc ''${MES_PREFIX}/lib/string/strcat.c
-    mescc ''${MES_PREFIX}/lib/string/strchr.c
-    mescc ''${MES_PREFIX}/lib/string/strlwr.c
-    mescc ''${MES_PREFIX}/lib/string/strncpy.c
-    mescc ''${MES_PREFIX}/lib/string/strrchr.c
-    mescc ''${MES_PREFIX}/lib/string/strstr.c
-    mescc ''${MES_PREFIX}/lib/string/strupr.c
-    mescc ''${MES_PREFIX}/lib/stub/sigaction.c
-    mescc ''${MES_PREFIX}/lib/stub/ldexp.c
-    mescc ''${MES_PREFIX}/lib/stub/mprotect.c
-    mescc ''${MES_PREFIX}/lib/stub/localtime.c
-    mescc ''${MES_PREFIX}/lib/stub/sigemptyset.c
-    mescc ''${MES_PREFIX}/lib/x86-mes-mescc/setjmp.c
-    mescc ''${MES_PREFIX}/lib/linux/close.c
-    mescc ''${MES_PREFIX}/lib/linux/rmdir.c
-    mescc ''${MES_PREFIX}/lib/linux/stat.c
-    catm libc+tcc.a libc.a islower.o isupper.o tolower.o toupper.o abtod.o dtoab.o search-path.o execvp.o fclose.o fdopen.o ferror.o fflush.o fopen.o fprintf.o fread.o fseek.o ftell.o fwrite.o printf.o remove.o snprintf.o sprintf.o sscanf.o vfprintf.o vprintf.o vsnprintf.o vsprintf.o vsscanf.o calloc.o qsort.o strtod.o strtof.o strtol.o strtold.o strtoll.o strtoul.o strtoull.o memmem.o strcat.o strchr.o strlwr.o strncpy.o strrchr.o strstr.o strupr.o sigaction.o ldexp.o mprotect.o localtime.o sigemptyset.o setjmp.o close.o rmdir.o stat.o
-    catm libc+tcc.s libc.s islower.s isupper.s tolower.s toupper.s abtod.s dtoab.s search-path.s execvp.s fclose.s fdopen.s ferror.s fflush.s fopen.s fprintf.s fread.s fseek.s ftell.s fwrite.s printf.s remove.s snprintf.s sprintf.s sscanf.s vfprintf.s vprintf.s vsnprintf.s vsprintf.s vsscanf.s calloc.s qsort.s strtod.s strtof.s strtol.s strtold.s strtoll.s strtoul.s strtoull.s memmem.s strcat.s strchr.s strlwr.s strncpy.s strrchr.s strstr.s strupr.s sigaction.s ldexp.s mprotect.s localtime.s sigemptyset.s setjmp.s close.s rmdir.s stat.s
-
-    # Build mes itself
-    mescc ''${MES_PREFIX}/src/builtins.c
-    mescc ''${MES_PREFIX}/src/cc.c
-    mescc ''${MES_PREFIX}/src/core.c
-    mescc ''${MES_PREFIX}/src/display.c
-    mescc ''${MES_PREFIX}/src/eval-apply.c
-    mescc ''${MES_PREFIX}/src/gc.c
-    mescc ''${MES_PREFIX}/src/globals.c
-    mescc ''${MES_PREFIX}/src/hash.c
-    mescc ''${MES_PREFIX}/src/lib.c
-    mescc ''${MES_PREFIX}/src/math.c
-    mescc ''${MES_PREFIX}/src/mes.c
-    mescc ''${MES_PREFIX}/src/module.c
-    mescc ''${MES_PREFIX}/src/posix.c
-    mescc ''${MES_PREFIX}/src/reader.c
-    mescc ''${MES_PREFIX}/src/stack.c
-    mescc ''${MES_PREFIX}/src/string.c
-    mescc ''${MES_PREFIX}/src/struct.c
-    mescc ''${MES_PREFIX}/src/symbol.c
-    mescc ''${MES_PREFIX}/src/vector.c
-
-    # Install libraries
-    cp libc.a ''${MES_PREFIX}/lib/x86-mes/
-    cp libc+tcc.a ''${MES_PREFIX}/lib/x86-mes/
-    cp libmescc.a ''${MES_PREFIX}/lib/x86-mes/
-    cp libc.s ''${MES_PREFIX}/lib/x86-mes/
-    cp libc+tcc.s ''${MES_PREFIX}/lib/x86-mes/
-    cp libmescc.s ''${MES_PREFIX}/lib/x86-mes/
-    cp crt1.o ''${MES_PREFIX}/lib/x86-mes/
-    cp crt1.s ''${MES_PREFIX}/lib/x86-mes/
-
-    # Link everything into new mes executable
-    ''${out}/bin/mes-m2 -e main ''${out}/bin/mescc.scm -- --base-address 0x08048000 -L ''${MES_PREFIX}/lib -nostdlib -o ''${out}/bin/mes -L . crt1.o builtins.o cc.o core.o display.o eval-apply.o gc.o globals.o hash.o lib.o math.o mes.o module.o posix.o reader.o stack.o string.o struct.o symbol.o vector.o -lc -lmescc
-  '';
-}) // {
-  mesPrefix = "/share/mes-${version}";
-}
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/default.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/default.nix
deleted file mode 100644
index d7643ee97224..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, system
-, newScope
-}:
-
-lib.makeScope newScope (self: with self; {
-  callPackage = self.callPackage;
-
-  runBareCommand = pname: builder: args: derivation {
-    inherit system builder args;
-    name = "${pname}-${version}";
-  };
-
-  inherit (callPackage ./sources.nix { }) version bootstrap-seeds-src m2-mesoplanet-src m2-planet-src m2libc mescc-tools-src mescc-tools-extra-src stage0-posix-x86-src;
-
-  hex0 = callPackage ./hex0.nix { };
-
-  kaem-minimal = callPackage ./kaem-minimal.nix { };
-
-  inherit (callPackage ./stage0-posix-x86.nix { }) blood-elf-0 hex2 kaem-unwrapped M1 M2;
-
-  mkKaemDerivation0 = args@{
-    name,
-    script,
-    ...
-  }:
-    derivation ({
-      inherit system name;
-      builder = kaem-unwrapped;
-      args = [
-        "--verbose"
-        "--strict"
-        "--file"
-        script
-      ];
-
-      ARCH = "x86";
-      OPERATING_SYSTEM = "linux";
-      BLOOD_FLAG = " ";
-      BASE_ADDRESS = "0x8048000";
-      ENDIAN_FLAG = "--little-endian";
-    } // (builtins.removeAttrs args [ "name" "script" ]));
-
-  mescc-tools = callPackage ./mescc-tools { };
-
-  mescc-tools-extra = callPackage ./mescc-tools-extra { };
-
-  inherit (callPackage ./utils.nix { }) writeTextFile writeText mkKaemDerivation;
-
-  # Now that mescc-tools-extra is available we can install kaem at /bin/kaem
-  # to make it findable in environments
-  kaem = mkKaemDerivation0 {
-    name = "kaem-${version}";
-    script = builtins.toFile "kaem-wrapper.kaem" ''
-      mkdir -p ''${out}/bin
-      cp ''${kaem-unwrapped} ''${out}/bin/kaem
-      chmod 555 ''${out}/bin/kaem
-    '';
-    PATH = lib.makeBinPath [ mescc-tools-extra ];
-    inherit kaem-unwrapped;
-  };
-})
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/hex0.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/hex0.nix
deleted file mode 100644
index 50c293a44706..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/hex0.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ runBareCommand
-, system
-, bootstrap-seeds-src
-}:
-let
-  throwSystem = throw "Unsupported system: ${system}";
-  arch = {
-    i686-linux = "x86";
-  }.${system} or throwSystem;
-
-  seed = "${bootstrap-seeds-src}/POSIX/${arch}/hex0-seed";
-  src = "${bootstrap-seeds-src}/POSIX/${arch}/hex0_${arch}.hex0";
-in
-runBareCommand "hex0" seed [ src (placeholder "out") ]
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/kaem-minimal.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/kaem-minimal.nix
deleted file mode 100644
index a142fb352933..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/kaem-minimal.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ runBareCommand
-, system
-, bootstrap-seeds-src
-, hex0
-}:
-let
-  throwSystem = throw "Unsupported system: ${system}";
-  arch = {
-    i686-linux = "x86";
-  }.${system} or throwSystem;
-
-  src = "${bootstrap-seeds-src}/POSIX/${arch}/kaem-minimal.hex0";
-in
-runBareCommand "kaem-minimal" hex0 [ src (placeholder "out") ]
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools-extra/build.kaem b/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools-extra/build.kaem
deleted file mode 100644
index 871762fe1bae..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools-extra/build.kaem
+++ /dev/null
@@ -1,20 +0,0 @@
-# This is a modified version of mescc-tools-extra/mescc-tools-extra.kaem
-# https://github.com/oriansj/mescc-tools-extra/blob/ec53af69d6d2119b47b369cd0ec37ac806e7ad60/mescc-tools-extra.kaem
-
-alias CC="${mescc-tools}/bin/M2-Mesoplanet --operating-system ${OPERATING_SYSTEM} --architecture ${ARCH} -f"
-
-# Create output folder
-CC ${src}/mkdir.c -o ./mkdir
-./mkdir -p ${out}/bin
-
-CC ${src}/sha256sum.c -o ${out}/bin/sha256sum
-CC ${src}/match.c -o ${out}/bin/match
-CC ${src}/mkdir.c -o ${out}/bin/mkdir
-CC ${src}/untar.c -o ${out}/bin/untar
-CC ${src}/ungz.c -o ${out}/bin/ungz
-CC ${src}/unbz2.c -o ${out}/bin/unbz2
-CC ${src}/catm.c -o ${out}/bin/catm
-CC ${src}/cp.c -o ${out}/bin/cp
-CC ${src}/chmod.c -o ${out}/bin/chmod
-CC ${src}/rm.c -o ${out}/bin/rm
-CC ${src}/replace.c -o ${out}/bin/replace
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools-extra/default.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools-extra/default.nix
deleted file mode 100644
index f1943508b205..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools-extra/default.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ mkKaemDerivation0
-, mescc-tools-extra-src
-, mescc-tools
-, version
-}:
-mkKaemDerivation0 {
-  name = "mescc-tools-extra-${version}";
-  script = ./build.kaem;
-
-  src = mescc-tools-extra-src;
-  inherit mescc-tools;
-}
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/build.kaem b/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/build.kaem
deleted file mode 100644
index 7d87db13bae2..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/build.kaem
+++ /dev/null
@@ -1,184 +0,0 @@
-# This is a modified version of stage0-posix/x86/mescc-tools-full-kaem.kaem
-# https://github.com/oriansj/stage0-posix-x86/blob/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa/mescc-tools-full-kaem.kaem
-
-${mkdir} -p ${out}/bin
-${cp} ${M2} ${out}/bin/M2
-${chmod} 0555 ${out}/bin/M2
-${cp} ${M1} ${out}/bin/M1
-${chmod} 0555 ${out}/bin/M1
-${cp} ${hex2} ${out}/bin/hex2
-${chmod} 0555 ${out}/bin/hex2
-
-# M2-Mesoplanet searches for runtime dependencies in environment variables
-# We can hardcode them with the "replace" utility from mescc-tools-extra
-${replace} \
-	--file ${m2-mesoplanet-src}/cc.c \
-	--output ./cc_patched.c \
-	--match-on "env_lookup(\"M2LIBC_PATH\")" \
-	--replace-with "\"${m2libc}\""
-${replace} \
-	--file ${m2-mesoplanet-src}/cc_spawn.c \
-	--output ./cc_spawn_patched.c \
-	--match-on "env_lookup(\"PATH\")" \
-	--replace-with "\"${out}/bin:\""
-
-###############################################
-# Phase-12 Build M2-Mesoplanet from M2-Planet #
-###############################################
-
-${M2} --architecture ${ARCH} \
-  -f ${m2libc}/sys/types.h \
-  -f ${m2libc}/stddef.h \
-  -f ${m2libc}/${ARCH}/linux/fcntl.c \
-  -f ${m2libc}/fcntl.c \
-  -f ${m2libc}/${ARCH}/linux/unistd.c \
-  -f ${m2libc}/${ARCH}/linux/sys/stat.c \
-  -f ${m2libc}/stdlib.c \
-  -f ${m2libc}/stdio.h \
-  -f ${m2libc}/stdio.c \
-  -f ${m2libc}/string.c \
-  -f ${m2libc}/bootstrappable.c \
-  -f ${m2-mesoplanet-src}/cc.h \
-  -f ${m2-mesoplanet-src}/cc_globals.c \
-  -f ${m2-mesoplanet-src}/cc_env.c \
-  -f ${m2-mesoplanet-src}/cc_reader.c \
-  -f ./cc_spawn_patched.c \
-  -f ${m2-mesoplanet-src}/cc_core.c \
-  -f ${m2-mesoplanet-src}/cc_macro.c \
-  -f ./cc_patched.c \
-  --debug \
-  -o ./M2-Mesoplanet-1.M1
-
-${blood-elf-0} ${ENDIAN_FLAG} ${BLOOD_FLAG} -f ./M2-Mesoplanet-1.M1 -o ./M2-Mesoplanet-1-footer.M1
-
-${M1} --architecture ${ARCH} \
-  ${ENDIAN_FLAG} \
-  -f ${m2libc}/${ARCH}/${ARCH}_defs.M1 \
-  -f ${m2libc}/${ARCH}/libc-full.M1 \
-  -f ./M2-Mesoplanet-1.M1 \
-  -f ./M2-Mesoplanet-1-footer.M1 \
-  -o ./M2-Mesoplanet-1.hex2
-
-${hex2} --architecture ${ARCH} \
-  ${ENDIAN_FLAG} \
-  --base-address ${BASE_ADDRESS} \
-  -f ${m2libc}/${ARCH}/ELF-${ARCH}-debug.hex2 \
-  -f ./M2-Mesoplanet-1.hex2 \
-  -o ${out}/bin/M2-Mesoplanet
-
-#################################################
-# Phase-13 Build final blood-elf from C sources #
-#################################################
-
-${M2} --architecture ${ARCH} \
-	-f ${m2libc}/sys/types.h \
-	-f ${m2libc}/stddef.h \
-	-f ${m2libc}/${ARCH}/linux/fcntl.c \
-	-f ${m2libc}/fcntl.c \
-	-f ${m2libc}/${ARCH}/linux/unistd.c \
-	-f ${m2libc}/stdlib.c \
-	-f ${m2libc}/stdio.h \
-	-f ${m2libc}/stdio.c \
-	-f ${m2libc}/bootstrappable.c \
-	-f ${mescc-tools-src}/stringify.c \
-	-f ${mescc-tools-src}/blood-elf.c \
-	--debug \
-	-o ./blood-elf-1.M1
-
-${blood-elf-0} ${BLOOD_FLAG} ${ENDIAN_FLAG} -f ./blood-elf-1.M1 -o ./blood-elf-1-footer.M1
-${M1} --architecture ${ARCH} \
-	${ENDIAN_FLAG} \
-	-f ${m2libc}/${ARCH}/${ARCH}_defs.M1 \
-	-f ${m2libc}/${ARCH}/libc-full.M1 \
-	-f ./blood-elf-1.M1 \
-	-f ./blood-elf-1-footer.M1 \
-	-o ./blood-elf-1.hex2
-
-${hex2} --architecture ${ARCH} \
-	${ENDIAN_FLAG} \
-	--base-address ${BASE_ADDRESS} \
-	-f ${m2libc}/${ARCH}/ELF-${ARCH}-debug.hex2 \
-	-f ./blood-elf-1.hex2 \
-	-o ${out}/bin/blood-elf
-
-# Now we have our shipping debuggable blood-elf, the rest will be down hill from
-# here as we have ALL of the core pieces of compiling and assembling debuggable
-# programs in a debuggable form with corresponding C source code.
-
-#############################################
-# Phase-14 Build get_machine from C sources #
-#############################################
-
-${M2} --architecture ${ARCH} \
-	-f ${m2libc}/sys/types.h \
-	-f ${m2libc}/stddef.h \
-	-f ${m2libc}/${ARCH}/linux/unistd.c \
-	-f ${m2libc}/${ARCH}/linux/fcntl.c \
-	-f ${m2libc}/fcntl.c \
-	-f ${m2libc}/stdlib.c \
-	-f ${m2libc}/stdio.h \
-	-f ${m2libc}/stdio.c \
-	-f ${m2libc}/bootstrappable.c \
-	-f ${mescc-tools-src}/get_machine.c \
-	--debug \
-	-o get_machine.M1
-
-${out}/bin/blood-elf ${BLOOD_FLAG} ${ENDIAN_FLAG} -f ./get_machine.M1 -o ./get_machine-footer.M1
-
-${M1} --architecture ${ARCH} \
-	${ENDIAN_FLAG} \
-	-f ${m2libc}/${ARCH}/${ARCH}_defs.M1 \
-	-f ${m2libc}/${ARCH}/libc-full.M1 \
-	-f ./get_machine.M1 \
-	-f ./get_machine-footer.M1 \
-	-o ./get_machine.hex2
-
-${hex2} --architecture ${ARCH} \
-	${ENDIAN_FLAG} \
-	--base-address ${BASE_ADDRESS} \
-	-f ${m2libc}/${ARCH}/ELF-${ARCH}-debug.hex2 \
-	-f ./get_machine.hex2 \
-	-o ${out}/bin/get_machine
-
-############################################
-# Phase-15 Build M2-Planet from M2-Planet  #
-############################################
-
-${M2} --architecture ${ARCH} \
-	-f ${m2libc}/sys/types.h \
-	-f ${m2libc}/stddef.h \
-	-f ${m2libc}/${ARCH}/linux/unistd.c \
-	-f ${m2libc}/${ARCH}/linux/fcntl.c \
-	-f ${m2libc}/fcntl.c \
-	-f ${m2libc}/stdlib.c \
-	-f ${m2libc}/stdio.h \
-	-f ${m2libc}/stdio.c \
-	-f ${m2libc}/bootstrappable.c \
-	-f ${m2-planet-src}/cc.h \
-	-f ${m2-planet-src}/cc_globals.c \
-	-f ${m2-planet-src}/cc_reader.c \
-	-f ${m2-planet-src}/cc_strings.c \
-	-f ${m2-planet-src}/cc_types.c \
-	-f ${m2-planet-src}/cc_core.c \
-	-f ${m2-planet-src}/cc_macro.c \
-	-f ${m2-planet-src}/cc.c \
-	--debug \
-	-o ./M2-1.M1
-
-${out}/bin/blood-elf ${ENDIAN_FLAG} ${BLOOD_FLAG} -f ./M2-1.M1 -o ./M2-1-footer.M1
-
-${M1} --architecture ${ARCH} \
-	${ENDIAN_FLAG} \
-	-f ${m2libc}/${ARCH}/${ARCH}_defs.M1 \
-	-f ${m2libc}/${ARCH}/libc-full.M1 \
-	-f ./M2-1.M1 \
-	-f ./M2-1-footer.M1 \
-	-o ./M2-1.hex2
-
-${hex2} --architecture ${ARCH} \
-	${ENDIAN_FLAG} \
-	--base-address ${BASE_ADDRESS} \
-	-f ${m2libc}/${ARCH}/ELF-${ARCH}-debug.hex2 \
-	-f ./M2-1.hex2 \
-	-o ${out}/bin/M2-Planet
-
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/default.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/default.nix
deleted file mode 100644
index 8e5e8a463b04..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/mescc-tools/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib
-, mkKaemDerivation0
-, M1
-, M2
-, blood-elf-0
-, hex2
-, m2libc
-, m2-mesoplanet-src
-, m2-planet-src
-, mescc-tools-src
-, mescc-tools-extra-src
-, version
-}:
-
-let
-  # We need a few tools from mescc-tools-extra to assemble the output folder
-  buildMesccToolsExtraUtil = name:
-    mkKaemDerivation0 {
-      name = "mescc-tools-extra-${name}-${version}";
-      script = builtins.toFile "build-${name}.kaem" ''
-        ''${M2} --architecture ''${ARCH} \
-          -f ''${m2libc}/sys/types.h \
-          -f ''${m2libc}/stddef.h \
-          -f ''${m2libc}/''${ARCH}/linux/fcntl.c \
-          -f ''${m2libc}/fcntl.c \
-          -f ''${m2libc}/''${ARCH}/linux/unistd.c \
-          -f ''${m2libc}/''${ARCH}/linux/sys/stat.c \
-          -f ''${m2libc}/stdlib.c \
-          -f ''${m2libc}/stdio.h \
-          -f ''${m2libc}/stdio.c \
-          -f ''${m2libc}/string.c \
-          -f ''${m2libc}/bootstrappable.c \
-          -f ''${mescc-tools-extra-src}/${name}.c \
-          --debug \
-          -o ${name}.M1
-
-        ''${blood-elf-0} ''${ENDIAN_FLAG} -f ${name}.M1 -o ${name}-footer.M1
-
-        ''${M1} --architecture ''${ARCH} \
-          ''${ENDIAN_FLAG} \
-          -f ''${m2libc}/''${ARCH}/''${ARCH}_defs.M1 \
-          -f ''${m2libc}/''${ARCH}/libc-full.M1 \
-          -f ${name}.M1 \
-          -f ${name}-footer.M1 \
-          -o ${name}.hex2
-
-        ''${hex2} --architecture ''${ARCH} \
-          ''${ENDIAN_FLAG} \
-          -f ''${m2libc}/''${ARCH}/ELF-''${ARCH}-debug.hex2 \
-          -f ${name}.hex2 \
-          --base-address ''${BASE_ADDRESS} \
-          -o ''${out}
-      '';
-      inherit M1 M2 blood-elf-0 hex2 m2libc mescc-tools-extra-src;
-    };
-  mkdir = buildMesccToolsExtraUtil "mkdir";
-  cp = buildMesccToolsExtraUtil "cp";
-  chmod = buildMesccToolsExtraUtil "chmod";
-  replace = buildMesccToolsExtraUtil "replace";
-in
-mkKaemDerivation0 {
-  name = "mescc-tools-${version}";
-  script = ./build.kaem;
-
-  inherit M1 M2 blood-elf-0 hex2 mkdir cp chmod replace m2libc m2-mesoplanet-src m2-planet-src mescc-tools-src;
-}
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/sources.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/sources.nix
deleted file mode 100644
index 098b99f304ac..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/sources.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{}:
-{
-  # Pinned from https://github.com/oriansj/stage0-posix/commit/4ad489ffc261ee036cfd33f20d939d7c5b05844e
-  version = "unstable-2023-04-16";
-
-  bootstrap-seeds-src = builtins.fetchTarball {
-    url = "https://github.com/oriansj/bootstrap-seeds/archive/e4974affa1934274a8b8c29f19c87e758e650f52.tar.gz";
-    sha256 = "0f325x9sixbv35b5s6cjd2qi41n84kmzia11n6w4r6rrldw6wci2";
-  };
-
-  m2-mesoplanet-src = builtins.fetchTarball {
-    url = "https://github.com/oriansj/M2-Mesoplanet/archive/4bf3e2eded821cf9b69fd63a033272197a8703f7.tar.gz";
-    sha256 = "0db13grmxg5hp1jj8vss2ms9c7znk319pkhmnd1ygzg5w8i2v0cj";
-  };
-
-  m2-planet-src = builtins.fetchTarball {
-    url = "https://github.com/oriansj/M2-Planet/archive/f02aaaf67bf004eccd5fd0efb33ced481a0d8346.tar.gz";
-    sha256 = "0bysizqr8nffzzjq6m59gs1m5z2smwfbymijjkxr3l8rxx819vck";
-  };
-
-  m2libc = builtins.fetchTarball {
-    url = "https://github.com/oriansj/M2libc/archive/1139b2bbf5f9c2618e52298917460ec75c345451.tar.gz";
-    sha256 = "113bsmpas8iwflnyjh34ap0p0y23bgdkca9viz9l87kwjbag5y4p";
-  };
-
-  mescc-tools-src = builtins.fetchTarball {
-    url = "https://github.com/oriansj/mescc-tools/archive/3f941824677d74b30d80de08436d63b783adc17f.tar.gz";
-    sha256 = "0cl5934giah2hdzi5q3w3qmkhpm7gx9qjc7nhbwvs3gbmq10nk36";
-  };
-
-  mescc-tools-extra-src = builtins.fetchTarball {
-    url = "https://github.com/oriansj/mescc-tools-extra/archive/ec53af69d6d2119b47b369cd0ec37ac806e7ad60.tar.gz";
-    sha256 = "1kn8mpx104ij9gxifl10dbyalizyn3ifszj5i3msidvr5k7ciay1";
-  };
-
-  stage0-posix-x86-src = builtins.fetchTarball {
-    url = "https://github.com/oriansj/stage0-posix-x86/archive/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa.tar.gz";
-    sha256 = "0fih58js6kpflbx9bkl3ikpmbxljlfpg36s78dnaiy6nim36aw7d";
-  };
-}
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/stage0-posix-x86.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/stage0-posix-x86.nix
deleted file mode 100644
index 457aa04bd85a..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/stage0-posix-x86.nix
+++ /dev/null
@@ -1,310 +0,0 @@
-# This is a translation of stage0-posix/stage0-posix/x86/mescc-tools-mini-kaem.kaem to nix
-# https://github.com/oriansj/stage0-posix-x86/blob/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa/mescc-tools-mini-kaem.kaem
-
-# Warning all binaries prior to the use of blood-elf will not be readable by
-# Objdump, you may need to use ndism or gdb to view the assembly in the binary.
-
-{ runBareCommand
-, system
-, hex0
-, stage0-posix-x86-src
-, m2libc
-, m2-planet-src
-, mescc-tools-src
-}:
-rec {
-  out = placeholder "out";
-
-  ################################
-  # Phase-1 Build hex1 from hex0 #
-  ################################
-
-  hex1 = runBareCommand "hex1" hex0 ["${stage0-posix-x86-src}/hex1_x86.hex0" out];
-
-  # hex1 adds support for single character labels and is available in various forms
-  # in mescc-tools/x86_bootstrap to allow you various ways to verify correctness
-
-  ################################
-  # Phase-2 Build hex2 from hex1 #
-  ################################
-
-  hex2-0 = runBareCommand "hex2" hex1 ["${stage0-posix-x86-src}/hex2_x86.hex1" out];
-
-  # hex2 adds support for long labels and absolute addresses thus allowing it
-  # to function as an effective linker for later stages of the bootstrap
-  # This is a minimal version which will be used to bootstrap a much more advanced
-  # version in a later stage.
-
-  #################################
-  # Phase-2b Build catm from hex2 #
-  #################################
-
-  catm = runBareCommand "catm" hex2-0 ["${stage0-posix-x86-src}/catm_x86.hex2" out];
-
-  # catm removes the need for cat or shell support for redirection by providing
-  # equivalent functionality via catm output_file input1 input2 ... inputN
-
-  ##############################
-  # Phase-3 Build M0 from hex2 #
-  ##############################
-
-  M0_hex2 = runBareCommand "M0.hex2" catm [out "${stage0-posix-x86-src}/ELF-i386.hex2" "${stage0-posix-x86-src}/M0_x86.hex2"];
-  M0 = runBareCommand "M0" hex2-0 [M0_hex2 out];
-
-  # M0 is the architecture specific version of M1 and is by design single
-  # architecture only and will be replaced by the C code version of M1
-
-  ################################
-  # Phase-4 Build cc_x86 from M0 #
-  ################################
-
-  cc_x86-0_hex2 = runBareCommand "cc_x86-0.hex2" M0 ["${stage0-posix-x86-src}/cc_x86.M1" out];
-  cc_x86-1_hex2 = runBareCommand "cc_x86-1.hex2" catm [out "${stage0-posix-x86-src}/ELF-i386.hex2" cc_x86-0_hex2];
-  cc_x86 = runBareCommand "cc_x86" hex2-0 [cc_x86-1_hex2 out];
-
-  #######################################
-  # Phase-5 Build M2-Planet from cc_x86 #
-  #######################################
-
-  M2-0_c = runBareCommand "M2-0.c" catm [
-    out
-    "${m2libc}/x86/linux/bootstrap.c"
-    "${m2-planet-src}/cc.h"
-    "${m2libc}/bootstrappable.c"
-    "${m2-planet-src}/cc_globals.c"
-    "${m2-planet-src}/cc_reader.c"
-    "${m2-planet-src}/cc_strings.c"
-    "${m2-planet-src}/cc_types.c"
-    "${m2-planet-src}/cc_core.c"
-    "${m2-planet-src}/cc_macro.c"
-    "${m2-planet-src}/cc.c"
-  ];
-  M2-0_M1 = runBareCommand "M2-0.M1" cc_x86 [M2-0_c out];
-  M2-0-0_M1 = runBareCommand "M2-0-0.M1" catm [out "${stage0-posix-x86-src}/x86_defs.M1" "${stage0-posix-x86-src}/libc-core.M1" M2-0_M1];
-  M2-0_hex2 = runBareCommand "M2-0.hex2" M0 [M2-0-0_M1 out];
-  M2-0-0_hex2 = runBareCommand "M2-0-0.hex2" catm [out "${stage0-posix-x86-src}/ELF-i386.hex2" M2-0_hex2];
-  M2 = runBareCommand "M2" hex2-0 [M2-0-0_hex2 out];
-
-  ############################################
-  # Phase-6 Build blood-elf-0 from C sources #
-  ############################################
-
-  blood-elf-0_M1 = runBareCommand "blood-elf-0.M1" M2 [
-    "--architecture" "x86"
-    "-f" "${m2libc}/x86/linux/bootstrap.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${mescc-tools-src}/stringify.c"
-    "-f" "${mescc-tools-src}/blood-elf.c"
-    "--bootstrap-mode"
-    "-o" out
-  ];
-
-  blood-elf-0-0_M1 = runBareCommand "blood-elf-0-0.M1" catm [out "${m2libc}/x86/x86_defs.M1" "${m2libc}/x86/libc-core.M1" blood-elf-0_M1];
-  blood-elf-0_hex2 = runBareCommand "blood-elf-0.hex2" M0 [blood-elf-0-0_M1 out];
-  blood-elf-0-0_hex2 = runBareCommand "blood-elf-0-0.hex2" catm [out "${m2libc}/x86/ELF-x86.hex2" blood-elf-0_hex2];
-  blood-elf-0 = runBareCommand "blood-elf-0" hex2-0 [blood-elf-0-0_hex2 out];
-
-  # This is the last stage where the binaries will not have debug info
-  # and the last piece built that isn't part of the output binaries
-
-  #####################################
-  # Phase-7 Build M1-0 from C sources #
-  #####################################
-
-  M1-macro-0_M1 = runBareCommand "M1-macro-0.M1" M2 [
-    "--architecture" "x86"
-    "-f" "${m2libc}/x86/linux/bootstrap.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${mescc-tools-src}/stringify.c"
-    "-f" "${mescc-tools-src}/M1-macro.c"
-    "--bootstrap-mode"
-    "--debug"
-    "-o" out
-  ];
-
-  M1-macro-0-footer_M1 = runBareCommand "M1-macro-0-footer.M1" blood-elf-0 ["-f" M1-macro-0_M1 "--little-endian" "-o" out];
-  M1-macro-0-0_M1 = runBareCommand "M1-macro-0-0.M1" catm [out "${m2libc}/x86/x86_defs.M1" "${m2libc}/x86/libc-core.M1" M1-macro-0_M1 M1-macro-0-footer_M1];
-  M1-macro-0_hex2 = runBareCommand "M1-macro-0.hex2" M0 [M1-macro-0-0_M1 out];
-  M1-macro-0-0_hex2 = runBareCommand "M1-macro-0-0.hex2" catm [out "${m2libc}/x86/ELF-x86-debug.hex2" M1-macro-0_hex2];
-  M1-0 = runBareCommand "M1-0" hex2-0 [M1-macro-0-0_hex2 out];
-
-  # This is the last stage where catm will need to be used and the last stage where
-  # M0 is used, as we will being using it's much more powerful and cross-platform
-  # version with a bunch of extra goodies.
-
-  #######################################
-  # Phase-8 Build hex2-1 from C sources #
-  #######################################
-
-  hex2_linker-0_M1 = runBareCommand "hex2_linker-0.M1" M2 [
-    "--architecture" "x86"
-    "-f" "${m2libc}/sys/types.h"
-    "-f" "${m2libc}/stddef.h"
-    "-f" "${m2libc}/x86/linux/unistd.c"
-    "-f" "${m2libc}/x86/linux/fcntl.c"
-    "-f" "${m2libc}/fcntl.c"
-    "-f" "${m2libc}/x86/linux/sys/stat.c"
-    "-f" "${m2libc}/stdlib.c"
-    "-f" "${m2libc}/stdio.h"
-    "-f" "${m2libc}/stdio.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${mescc-tools-src}/hex2.h"
-    "-f" "${mescc-tools-src}/hex2_linker.c"
-    "-f" "${mescc-tools-src}/hex2_word.c"
-    "-f" "${mescc-tools-src}/hex2.c"
-    "--debug"
-    "-o" out
-  ];
-
-  hex2_linker-0-footer_M1 = runBareCommand "hex2_linker-0-footer.M1" blood-elf-0 ["-f" hex2_linker-0_M1 "--little-endian" "-o" out];
-
-  hex2_linker-0_hex2 = runBareCommand "hex2_linker-0.hex2" M1-0 [
-    "--architecture" "x86"
-    "--little-endian"
-    "-f" "${m2libc}/x86/x86_defs.M1"
-    "-f" "${m2libc}/x86/libc-full.M1"
-    "-f" hex2_linker-0_M1
-    "-f" hex2_linker-0-footer_M1
-    "-o" out
-  ];
-
-  hex2_linker-0-0_hex2 = runBareCommand "hex2_linker-0-0.hex2" catm [out "${m2libc}/x86/ELF-x86-debug.hex2" hex2_linker-0_hex2];
-
-  hex2-1 = runBareCommand "hex2-1" hex2-0 [hex2_linker-0-0_hex2 out];
-
-  # This is the last stage where we will be using the handwritten hex2 and instead
-  # be using the far more powerful, cross-platform version with a bunch more goodies
-
-  ###################################
-  # Phase-9 Build M1 from C sources #
-  ###################################
-
-  M1-macro-1_M1 = runBareCommand "M1-macro-1.M1" M2 [
-    "--architecture" "x86"
-    "-f" "${m2libc}/sys/types.h"
-    "-f" "${m2libc}/stddef.h"
-    "-f" "${m2libc}/x86/linux/fcntl.c"
-    "-f" "${m2libc}/fcntl.c"
-    "-f" "${m2libc}/x86/linux/unistd.c"
-    "-f" "${m2libc}/string.c"
-    "-f" "${m2libc}/stdlib.c"
-    "-f" "${m2libc}/stdio.h"
-    "-f" "${m2libc}/stdio.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${mescc-tools-src}/stringify.c"
-    "-f" "${mescc-tools-src}/M1-macro.c"
-    "--debug"
-    "-o" out
-  ];
-
-  M1-macro-1-footer_M1 = runBareCommand "M1-macro-1-footer.M1" blood-elf-0 ["-f" M1-macro-1_M1 "--little-endian" "-o" out];
-
-  M1-macro-1_hex2 = runBareCommand "M1-macro-1.hex2" M1-0 [
-    "--architecture" "x86"
-    "--little-endian"
-    "-f" "${m2libc}/x86/x86_defs.M1"
-    "-f" "${m2libc}/x86/libc-full.M1"
-    "-f" M1-macro-1_M1
-    "-f" M1-macro-1-footer_M1
-    "-o" out
-  ];
-
-  M1 = runBareCommand "M1" hex2-1 [
-    "--architecture" "x86"
-    "--little-endian"
-    "--base-address" "0x8048000"
-    "-f" "${m2libc}/x86/ELF-x86-debug.hex2"
-    "-f" M1-macro-1_hex2
-    "-o" out
-  ];
-
-  ######################################
-  # Phase-10 Build hex2 from C sources #
-  ######################################
-
-  hex2_linker-2_M1 = runBareCommand "hex2_linker-2.M1" M2 [
-    "--architecture" "x86"
-    "-f" "${m2libc}/sys/types.h"
-    "-f" "${m2libc}/stddef.h"
-    "-f" "${m2libc}/x86/linux/unistd.c"
-    "-f" "${m2libc}/x86/linux/fcntl.c"
-    "-f" "${m2libc}/fcntl.c"
-    "-f" "${m2libc}/x86/linux/sys/stat.c"
-    "-f" "${m2libc}/stdlib.c"
-    "-f" "${m2libc}/stdio.h"
-    "-f" "${m2libc}/stdio.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${mescc-tools-src}/hex2.h"
-    "-f" "${mescc-tools-src}/hex2_linker.c"
-    "-f" "${mescc-tools-src}/hex2_word.c"
-    "-f" "${mescc-tools-src}/hex2.c"
-    "--debug"
-    "-o" out
-  ];
-
-  hex2_linker-2-footer_M1 = runBareCommand "hex2_linker-2-footer.M1" blood-elf-0 ["-f" hex2_linker-2_M1 "--little-endian" "-o" out];
-
-  hex2_linker-2_hex2 = runBareCommand "hex2_linker-2.hex2" M1 [
-    "--architecture" "x86"
-    "--little-endian"
-    "-f" "${m2libc}/x86/x86_defs.M1"
-    "-f" "${m2libc}/x86/libc-full.M1"
-    "-f" hex2_linker-2_M1
-    "-f" hex2_linker-2-footer_M1
-    "-o" out
-  ];
-
-  hex2 = runBareCommand "hex2" hex2-1 [
-    "--architecture" "x86"
-    "--little-endian"
-    "--base-address" "0x8048000"
-    "-f" "${m2libc}/x86/ELF-x86-debug.hex2"
-    "-f" hex2_linker-2_hex2
-    "-o" out
-  ];
-
-  ######################################
-  # Phase-11 Build kaem from C sources #
-  ######################################
-
-  kaem_M1 = runBareCommand "kaem.M1" M2 [
-    "--architecture" "x86"
-    "-f" "${m2libc}/sys/types.h"
-    "-f" "${m2libc}/stddef.h"
-    "-f" "${m2libc}/string.c"
-    "-f" "${m2libc}/x86/linux/unistd.c"
-    "-f" "${m2libc}/x86/linux/fcntl.c"
-    "-f" "${m2libc}/fcntl.c"
-    "-f" "${m2libc}/stdlib.c"
-    "-f" "${m2libc}/stdio.h"
-    "-f" "${m2libc}/stdio.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${mescc-tools-src}/Kaem/kaem.h"
-    "-f" "${mescc-tools-src}/Kaem/variable.c"
-    "-f" "${mescc-tools-src}/Kaem/kaem_globals.c"
-    "-f" "${mescc-tools-src}/Kaem/kaem.c"
-    "--debug"
-    "-o" out
-  ];
-
-  kaem-footer_M1 = runBareCommand "kaem-footer.M1" blood-elf-0 ["-f" kaem_M1 "--little-endian" "-o" out];
-
-  kaem_hex2 = runBareCommand "kaem.hex2" M1 [
-    "--architecture" "x86"
-    "--little-endian"
-    "-f" "${m2libc}/x86/x86_defs.M1"
-    "-f" "${m2libc}/x86/libc-full.M1"
-    "-f" kaem_M1
-    "-f" kaem-footer_M1
-    "-o" out
-  ];
-
-  kaem-unwrapped = runBareCommand "kaem-unwrapped" hex2 [
-    "--architecture" "x86"
-    "--little-endian"
-    "-f" "${m2libc}/x86/ELF-x86-debug.hex2"
-    "-f" kaem_hex2
-    "--base-address" "0x8048000"
-    "-o" out
-  ];
-}
diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/utils.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/utils.nix
deleted file mode 100644
index 8b013d30b20f..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/stage0-posix/utils.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, system
-, mkKaemDerivation0
-, kaem
-, mescc-tools
-, mescc-tools-extra
-}:
-
-rec {
-  writeTextFile =
-    { name # the name of the derivation
-    , text
-    , executable ? false # run chmod +x ?
-    , destination ? ""   # relative path appended to $out eg "/bin/foo"
-    , allowSubstitutes ? false
-    , preferLocalBuild ? true
-    }:
-    mkKaemDerivation0 {
-      inherit name text executable allowSubstitutes preferLocalBuild;
-      passAsFile = [ "text" ];
-
-      PATH = lib.makeBinPath [ mescc-tools-extra ];
-      script = builtins.toFile "write-text-file.kaem" ''
-        target=''${out}${destination}
-        if match x${if builtins.dirOf destination == "" then "0" else "1"} x1; then
-          mkdir -p ''${out}${builtins.dirOf destination}
-        fi
-        cp ''${textPath} ''${target}
-        if match x''${executable} x1; then
-          chmod 555 ''${target}
-        fi
-      '';
-    };
-
-  writeText = name: text: writeTextFile {inherit name text;};
-
-  mkKaemDerivation = args@{
-    pname ? null,
-    version ? null,
-    name ? null,
-    buildPhase,
-    buildInputs ? [],
-    ...
-  }:
-    assert name == null -> pname != null && version != null;
-    let
-      rname = if name != null then name else "${pname}-${version}";
-    in
-    derivation ({
-      inherit system;
-      name = rname;
-
-      builder = "${kaem}/bin/kaem";
-      args = [
-        "--verbose"
-        "--strict"
-        "--file"
-        (writeText "${rname}-builder" buildPhase)
-      ];
-
-      PATH = lib.makeBinPath (buildInputs ++ [ kaem mescc-tools mescc-tools-extra ]);
-    } // (builtins.removeAttrs args [ "pname" "version" "name" "buildPhase" "buildInputs" ]));
-}
diff --git a/pkgs/os-specific/linux/trusting-trust/tinycc/bootstrappable.nix b/pkgs/os-specific/linux/trusting-trust/tinycc/bootstrappable.nix
deleted file mode 100644
index 872295a74072..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/tinycc/bootstrappable.nix
+++ /dev/null
@@ -1,160 +0,0 @@
-# Bootstrappable TCC is a fork from mainline TCC development
-# that can be compiled by MesCC
-
-{ lib
-, mkKaemDerivation
-, fetchurl
-, mes
-, buildTinyccN
-, unified-libc
-}:
-let
-  version = "unstable-2023-04-20";
-  src = builtins.fetchTarball {
-    url = "https://gitlab.com/janneke/tinycc/-/archive/80114c4da6b17fbaabb399cc29f427e368309bc8/tinycc-80114c4da6b17fbaabb399cc29f427e368309bc8.tar.gz";
-    sha256 = "1xhn5qgph32dlxp3fkl4d78f21hvlb2r5dpxvh295x8spkbmbrwp";
-  };
-
-  mes-tcc = mkKaemDerivation rec {
-    pname = "mes-tcc";
-    version = "0.9.27";
-
-    buildPhase = ''
-      # Create config.h
-      catm config.h
-
-      ${mes}/bin/mes --no-auto-compile -e main ${mes}/bin/mescc.scm -- \
-        -S \
-        -o tcc.s \
-        -I . \
-        -D BOOTSTRAP=1 \
-        -I ${src} \
-        -D TCC_TARGET_I386=1 \
-        -D inline= \
-        -D CONFIG_TCCDIR=\"''${out}/lib\" \
-        -D CONFIG_SYSROOT=\"\" \
-        -D CONFIG_TCC_CRTPREFIX=\"''${out}/lib\" \
-        -D CONFIG_TCC_ELFINTERP=\"/mes/loader\" \
-        -D CONFIG_TCC_SYSINCLUDEPATHS=\"${mes}${mes.mesPrefix}/include\" \
-        -D TCC_LIBGCC=\"${mes}${mes.mesPrefix}/lib/x86-mes/libc.a\" \
-        -D CONFIG_TCC_LIBTCC1_MES=0 \
-        -D CONFIG_TCCBOOT=1 \
-        -D CONFIG_TCC_STATIC=1 \
-        -D CONFIG_USE_LIBGCC=1 \
-        -D TCC_MES_LIBC=1 \
-        -D TCC_VERSION=\"${version}\" \
-        -D ONE_SOURCE=1 \
-        ${src}/tcc.c
-
-      mkdir -p ''${out}/bin
-      ${mes}/bin/mes --no-auto-compile -e main ${mes}/bin/mescc.scm -- \
-        -l c+tcc \
-        -o ''${out}/bin/tcc \
-        tcc.s
-
-      # Quick test
-      ''${out}/bin/tcc -version
-
-      # Recompile the mes C library
-      mkdir -p ''${out}/lib
-      cd ${mes}${mes.mesPrefix}
-
-      # crt1.o
-      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crt1.o lib/linux/x86-mes-gcc/crt1.c
-
-      # crtn.o
-      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crtn.o lib/linux/x86-mes-gcc/crtn.c
-
-      # crti.o
-      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crti.o lib/linux/x86-mes-gcc/crti.c
-
-      # libc+gcc.a
-      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/unified-libc.o ${unified-libc}
-      ''${out}/bin/tcc -ar cr ''${out}/lib/libc.a ''${TMPDIR}/unified-libc.o
-
-      # libtcc1.a
-      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/libtcc1.o lib/libtcc1.c
-      ''${out}/bin/tcc -ar cr ''${out}/lib/libtcc1.a ''${TMPDIR}/libtcc1.o
-
-      # libgetopt.a
-      ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/getopt.o lib/posix/getopt.c
-      ''${out}/bin/tcc -ar cr ''${out}/lib/libgetopt.a ''${TMPDIR}/getopt.o
-    '';
-  };
-
-  boot0-tcc = buildTinyccN {
-    pname = "boot0-tcc";
-    inherit src version;
-    prev = mes-tcc;
-    buildOptions = [
-      "-D HAVE_LONG_LONG_STUB=1"
-      "-D HAVE_SETJMP=1"
-    ];
-    libtccBuildOptions = [
-      "-D HAVE_LONG_LONG_STUB=1"
-    ];
-  };
-
-  boot1-tcc = buildTinyccN {
-    pname = "boot1-tcc";
-    inherit src version;
-    prev = boot0-tcc;
-    buildOptions = [
-      "-D HAVE_BITFIELD=1"
-      "-D HAVE_LONG_LONG=1"
-      "-D HAVE_SETJMP=1"
-    ];
-    libtccBuildOptions = [
-      "-D HAVE_LONG_LONG=1"
-    ];
-  };
-
-  boot2-tcc = buildTinyccN {
-    pname = "boot2-tcc";
-    inherit src version;
-    prev = boot1-tcc;
-    buildOptions = [
-      "-D HAVE_BITFIELD=1"
-      "-D HAVE_FLOAT_STUB=1"
-      "-D HAVE_LONG_LONG=1"
-      "-D HAVE_SETJMP=1"
-    ];
-    libtccBuildOptions = [
-      "-D HAVE_FLOAT_STUB=1"
-      "-D HAVE_LONG_LONG=1"
-    ];
-  };
-
-  boot3-tcc = buildTinyccN {
-    pname = "boot3-tcc";
-    inherit src version;
-    prev = boot2-tcc;
-    buildOptions = [
-      "-D HAVE_BITFIELD=1"
-      "-D HAVE_FLOAT=1"
-      "-D HAVE_LONG_LONG=1"
-      "-D HAVE_SETJMP=1"
-    ];
-    libtccBuildOptions = [
-      "-D HAVE_FLOAT=1"
-      "-D HAVE_LONG_LONG=1"
-    ];
-  };
-
-  boot4-tcc = buildTinyccN {
-    pname = "boot4-tcc";
-    inherit src version;
-    prev = boot3-tcc;
-    buildOptions = [
-      "-D HAVE_BITFIELD=1"
-      "-D HAVE_FLOAT=1"
-      "-D HAVE_LONG_LONG=1"
-      "-D HAVE_SETJMP=1"
-    ];
-    libtccBuildOptions = [
-      "-D HAVE_FLOAT=1"
-      "-D HAVE_LONG_LONG=1"
-    ];
-  };
-in
-boot4-tcc
diff --git a/pkgs/os-specific/linux/trusting-trust/tinycc/default.nix b/pkgs/os-specific/linux/trusting-trust/tinycc/default.nix
deleted file mode 100644
index f7e8bf7d2f8f..000000000000
--- a/pkgs/os-specific/linux/trusting-trust/tinycc/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{ lib
-, mkKaemDerivation
-, fetchurl
-, callPackage
-, mes
-}:
-let
-  version = "unstable-2023-04-20";
-  src = builtins.fetchTarball {
-    url = "https://repo.or.cz/tinycc.git/snapshot/86f3d8e33105435946383aee52487b5ddf918140.tar.gz";
-    sha256 = "009xvbiskg2ims2xag8w78yksnrqpm33asq5arxaph05hd59yss0";
-  };
-
-  unified-libc = mkKaemDerivation {
-    name = "mes-unified-libc.c";
-    buildPhase = ''
-      cd ${mes}${mes.mesPrefix}/lib
-      catm ''${out} ctype/isalnum.c ctype/isalpha.c ctype/isascii.c ctype/iscntrl.c ctype/isdigit.c ctype/isgraph.c ctype/islower.c ctype/isnumber.c ctype/isprint.c ctype/ispunct.c ctype/isspace.c ctype/isupper.c ctype/isxdigit.c ctype/tolower.c ctype/toupper.c dirent/closedir.c dirent/__getdirentries.c dirent/opendir.c dirent/readdir.c linux/access.c linux/brk.c linux/chdir.c linux/chmod.c linux/clock_gettime.c linux/close.c linux/dup2.c linux/dup.c linux/execve.c linux/fcntl.c linux/fork.c linux/fsync.c linux/fstat.c linux/_getcwd.c linux/getdents.c linux/getegid.c linux/geteuid.c linux/getgid.c linux/getpid.c linux/getppid.c linux/getrusage.c linux/gettimeofday.c linux/getuid.c linux/ioctl.c linux/ioctl3.c linux/kill.c linux/link.c linux/lseek.c linux/lstat.c linux/malloc.c linux/mkdir.c linux/mknod.c linux/nanosleep.c linux/_open3.c linux/pipe.c linux/_read.c linux/readlink.c linux/rename.c linux/rmdir.c linux/setgid.c linux/settimer.c linux/setuid.c linux/signal.c linux/sigprogmask.c linux/symlink.c linux/stat.c linux/time.c linux/unlink.c linux/waitpid.c linux/x86-mes-gcc/_exit.c linux/x86-mes-gcc/syscall.c linux/x86-mes-gcc/_write.c math/ceil.c math/fabs.c math/floor.c mes/abtod.c mes/abtol.c mes/__assert_fail.c mes/assert_msg.c mes/__buffered_read.c mes/cast.c mes/dtoab.c mes/eputc.c mes/eputs.c mes/fdgetc.c mes/fdgets.c mes/fdputc.c mes/fdputs.c mes/fdungetc.c mes/globals.c mes/itoa.c mes/ltoab.c mes/ltoa.c mes/__mes_debug.c mes/mes_open.c mes/ntoab.c mes/oputc.c mes/oputs.c mes/search-path.c mes/ultoa.c mes/utoa.c posix/alarm.c posix/buffered-read.c posix/execl.c posix/execlp.c posix/execv.c posix/execvp.c posix/getcwd.c posix/getenv.c posix/isatty.c posix/mktemp.c posix/open.c posix/raise.c posix/sbrk.c posix/setenv.c posix/sleep.c posix/unsetenv.c posix/wait.c posix/write.c stdio/clearerr.c stdio/fclose.c stdio/fdopen.c stdio/feof.c stdio/ferror.c stdio/fflush.c stdio/fgetc.c stdio/fgets.c stdio/fileno.c stdio/fopen.c stdio/fprintf.c stdio/fputc.c stdio/fputs.c stdio/fread.c stdio/freopen.c stdio/fscanf.c stdio/fseek.c stdio/ftell.c stdio/fwrite.c stdio/getc.c stdio/getchar.c stdio/perror.c stdio/printf.c stdio/putc.c stdio/putchar.c stdio/remove.c stdio/snprintf.c stdio/sprintf.c stdio/sscanf.c stdio/ungetc.c stdio/vfprintf.c stdio/vfscanf.c stdio/vprintf.c stdio/vsnprintf.c stdio/vsprintf.c stdio/vsscanf.c stdlib/abort.c stdlib/abs.c stdlib/alloca.c stdlib/atexit.c stdlib/atof.c stdlib/atoi.c stdlib/atol.c stdlib/calloc.c stdlib/__exit.c stdlib/exit.c stdlib/free.c stdlib/mbstowcs.c stdlib/puts.c stdlib/qsort.c stdlib/realloc.c stdlib/strtod.c stdlib/strtof.c stdlib/strtol.c stdlib/strtold.c stdlib/strtoll.c stdlib/strtoul.c stdlib/strtoull.c string/bcmp.c string/bcopy.c string/bzero.c string/index.c string/memchr.c string/memcmp.c string/memcpy.c string/memmem.c string/memmove.c string/memset.c string/rindex.c string/strcat.c string/strchr.c string/strcmp.c string/strcpy.c string/strcspn.c string/strdup.c string/strerror.c string/strlen.c string/strlwr.c string/strncat.c string/strncmp.c string/strncpy.c string/strpbrk.c string/strrchr.c string/strspn.c string/strstr.c string/strupr.c stub/atan2.c stub/bsearch.c stub/chown.c stub/__cleanup.c stub/cos.c stub/ctime.c stub/exp.c stub/fpurge.c stub/freadahead.c stub/frexp.c stub/getgrgid.c stub/getgrnam.c stub/getlogin.c stub/getpgid.c stub/getpgrp.c stub/getpwnam.c stub/getpwuid.c stub/gmtime.c stub/ldexp.c stub/localtime.c stub/log.c stub/mktime.c stub/modf.c stub/mprotect.c stub/pclose.c stub/popen.c stub/pow.c stub/rand.c stub/rewind.c stub/setbuf.c stub/setgrent.c stub/setlocale.c stub/setvbuf.c stub/sigaction.c stub/sigaddset.c stub/sigblock.c stub/sigdelset.c stub/sigemptyset.c stub/sigsetmask.c stub/sin.c stub/sys_siglist.c stub/system.c stub/sqrt.c stub/strftime.c stub/times.c stub/ttyname.c stub/umask.c stub/utime.c x86-mes-gcc/setjmp.c
-    '';
-  };
-
-  buildTinyccN = {
-    pname,
-    src,
-    version,
-    prev,
-    buildOptions,
-    libtccBuildOptions,
-  }:
-    let
-      options = lib.strings.concatStringsSep " " buildOptions;
-      libtccOptions = lib.strings.concatStringsSep " " libtccBuildOptions;
-    in
-    mkKaemDerivation {
-      inherit pname version;
-      buildPhase = ''
-        catm config.h
-        mkdir -p ''${out}/bin ''${out}/lib
-        ${prev}/bin/tcc \
-          -g \
-          -v \
-          -static \
-          -o ''${out}/bin/tcc \
-          -D BOOTSTRAP=1 \
-          ${options} \
-          -I . \
-          -I ${src} \
-          -D TCC_TARGET_I386=1 \
-          -D CONFIG_TCCDIR=\"''${out}/lib\" \
-          -D CONFIG_TCC_CRTPREFIX=\"''${out}/lib\" \
-          -D CONFIG_TCC_ELFINTERP=\"\" \
-          -D CONFIG_TCC_LIBPATHS=\"''${out}/lib\" \
-          -D CONFIG_TCC_SYSINCLUDEPATHS=\"${mes}${mes.mesPrefix}/include:${src}/include\" \
-          -D TCC_LIBGCC=\"libc.a\" \
-          -D TCC_LIBTCC1=\"libtcc1.a\" \
-          -D CONFIG_TCCBOOT=1 \
-          -D CONFIG_TCC_STATIC=1 \
-          -D CONFIG_USE_LIBGCC=1 \
-          -D TCC_MES_LIBC=1 \
-          -D TCC_VERSION=\"${version}\" \
-          -D ONE_SOURCE=1 \
-          -L ${prev}/lib \
-          ${src}/tcc.c
-
-        ''${out}/bin/tcc -v
-
-        cd ${mes}${mes.mesPrefix}
-        # Recompile libc: crt{1,n,i}, libtcc.a, libc.a, libgetopt.a
-        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crt1.o lib/linux/x86-mes-gcc/crt1.c
-        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crtn.o lib/linux/x86-mes-gcc/crtn.c
-        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${out}/lib/crti.o lib/linux/x86-mes-gcc/crti.c
-        ''${out}/bin/tcc -c -D TCC_TARGET_I386=1 ${libtccOptions} -o ''${TMPDIR}/libtcc1.o ${src}/lib/libtcc1.c
-        ''${out}/bin/tcc -ar cr ''${out}/lib/libtcc1.a ''${TMPDIR}/libtcc1.o
-        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/unified-libc.o ${unified-libc}
-        ''${out}/bin/tcc -ar cr ''${out}/lib/libc.a ''${TMPDIR}/unified-libc.o
-        ''${out}/bin/tcc -c -D HAVE_CONFIG_H=1 -I include -I include/linux/x86 -o ''${TMPDIR}/getopt.o lib/posix/getopt.c
-        ''${out}/bin/tcc -ar cr ''${out}/lib/libgetopt.a ''${TMPDIR}/getopt.o
-      '';
-    };
-
-  boot4-tcc = callPackage ./bootstrappable.nix { inherit buildTinyccN unified-libc; };
-
-  tccdefs = mkKaemDerivation {
-    pname = "tccdefs";
-    inherit version;
-    buildPhase = ''
-      mkdir ''${out}
-      ${boot4-tcc}/bin/tcc -static -DC2STR -o c2str ${src}/conftest.c
-      ./c2str ${src}/include/tccdefs.h ''${out}/tccdefs_.h
-    '';
-  };
-
-  boot5-tcc = buildTinyccN {
-    pname = "boot5-tcc";
-    inherit src version;
-    prev = boot4-tcc;
-    buildOptions = [
-      "-D HAVE_BITFIELD=1"
-      "-D HAVE_FLOAT=1"
-      "-D HAVE_LONG_LONG=1"
-      "-D HAVE_SETJMP=1"
-      "-D CONFIG_TCC_PREDEFS=1"
-      "-I ${tccdefs}"
-      "-D CONFIG_TCC_SEMLOCK=0"
-    ];
-    libtccBuildOptions = [
-      "-D HAVE_FLOAT=1"
-      "-D HAVE_LONG_LONG=1"
-      "-D CONFIG_TCC_PREDEFS=1"
-      "-I ${tccdefs}"
-      "-D CONFIG_TCC_SEMLOCK=0"
-    ];
-  };
-
-  tinycc-with-mes-libc = buildTinyccN {
-    pname = "tinycc-with-mes-libc";
-    inherit src version;
-    prev = boot5-tcc;
-    buildOptions = [
-      "-std=c99"
-      "-D HAVE_BITFIELD=1"
-      "-D HAVE_FLOAT=1"
-      "-D HAVE_LONG_LONG=1"
-      "-D HAVE_SETJMP=1"
-      "-D CONFIG_TCC_PREDEFS=1"
-      "-I ${tccdefs}"
-      "-D CONFIG_TCC_SEMLOCK=0"
-    ];
-    libtccBuildOptions = [
-      "-D HAVE_FLOAT=1"
-      "-D HAVE_LONG_LONG=1"
-      "-D CONFIG_TCC_PREDEFS=1"
-      "-I ${tccdefs}"
-      "-D CONFIG_TCC_SEMLOCK=0"
-    ];
-  };
-in
-tinycc-with-mes-libc
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f21cec291fb6..dfdc90afaa85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26943,6 +26943,8 @@ with pkgs;
 
   metastore = callPackage ../os-specific/linux/metastore { };
 
+  minimal-bootstrap = recurseIntoAttrs (callPackage ../os-specific/linux/minimal-bootstrap { });
+
   mingetty = callPackage ../os-specific/linux/mingetty { };
 
   miraclecast = callPackage ../os-specific/linux/miraclecast { };
@@ -27459,8 +27461,6 @@ with pkgs;
 
   trust-dns = callPackage ../servers/dns/trust-dns { };
 
-  trusting-trust = recurseIntoAttrs (callPackage ../os-specific/linux/trusting-trust { });
-
   trustymail = callPackage ../tools/security/trustymail { };
 
   tunctl = callPackage ../os-specific/linux/tunctl { };
