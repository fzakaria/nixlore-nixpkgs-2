From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv: extend buffer overflow check coverage
Date: Mon, 16 Jan 2023 18:08:35 +0000
Message-ID: <211122.patch.a655823fd36a@nixpkgs.nixlore.dev>
In-Reply-To: <211122@nixpkgs.nixlore.dev>
References: <211122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211122/commits/a655823fd36abb133a1a53cd263ebf7a3d393d73
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the -D_FORTIFY_SOURCE=2 compiler option with -D_FORTIFY_SOURCE=3
to extend coverage of buffer overflow checks.

With -D_FORTIFY_SOURCE=2, overflow protection is limited to buffers
whose size can be determined at compile time. glibc 2.34 introduces a
new fortification level (-D_FORTIFY_SOURCE=3) that permits checks for
buffers whose size needs to be computed at run time, when used with
GCC ≥ 12 or Clang ≥ 9.
---
 doc/stdenv/stdenv.chapter.md                   | 2 +-
 pkgs/build-support/cc-wrapper/add-hardening.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 7d861860a723..b4661c9c1363 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1221,7 +1221,7 @@ bin/blib.a(bios_console.o): In function `bios_handle_cup':
 
 #### `fortify` {#fortify}
 
-Adds the `-O2 -D_FORTIFY_SOURCE=2` compiler options. During code generation the compiler knows a great deal of information about buffer sizes (where possible), and attempts to replace insecure unlimited length buffer function calls with length-limited ones. This is especially useful for old, crufty code. Additionally, format strings in writable memory that contain `%n` are blocked. If an application depends on such a format string, it will need to be worked around.
+Adds the `-O2 -D_FORTIFY_SOURCE=3` compiler options. During code generation the compiler knows a great deal of information about buffer sizes (where possible), and attempts to replace insecure unlimited length buffer function calls with length-limited ones. This is especially useful for old, crufty code. Additionally, format strings in writable memory that contain `%n` are blocked. If an application depends on such a format string, it will need to be worked around.
 
 Additionally, some warnings are enabled which might trigger build failures if compiler warnings are treated as errors in the package build. In this case, set `NIX_CFLAGS_COMPILE` to `-Wno-error=warning-type`.
 
diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index b23fda1fed75..6bdfc2539d2d 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -40,7 +40,7 @@ for flag in "${!hardeningEnableMap[@]}"; do
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling fortify >&2; fi
       # Use -U_FORTIFY_SOURCE to avoid warnings on toolchains that explicitly
       # set -D_FORTIFY_SOURCE=0 (like 'clang -fsanitize=address').
-      hardeningCFlags+=('-O2' '-U_FORTIFY_SOURCE' '-D_FORTIFY_SOURCE=2')
+      hardeningCFlags+=('-O2' '-U_FORTIFY_SOURCE' '-D_FORTIFY_SOURCE=3')
       ;;
     stackprotector)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling stackprotector >&2; fi
