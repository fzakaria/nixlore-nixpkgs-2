From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gawk: disable PMA on musl
Date: Tue, 10 Jan 2023 23:40:36 +0000
Message-ID: <210124.patch.891713cf766d@nixpkgs.nixlore.dev>
In-Reply-To: <210124@nixpkgs.nixlore.dev>
References: <210124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210124/commits/891713cf766d0efb209d8d05a7957d3c8971f9da
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails on CFLAGS=-fPIE toolchain as:

    ld: .../x86_64-unknown-linux-musl/11.3.0/crtbegin.o: relocation R_X86_64_32
      against hidden symbol `TMC_END' can not be used when making a PIE object

It's caused by LDFLAGS=-fno-pie used by gawk in pma mode.
Let's disable pma on musl.
---
 pkgs/tools/text/gawk/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index f07da96aa48b..127e9ab7e5db 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -46,6 +46,13 @@ stdenv.mkDerivation rec {
   configureFlags = [
     (if withSigsegv then "--with-libsigsegv-prefix=${libsigsegv}" else "--without-libsigsegv")
     (if interactive then "--with-readline=${readline.dev}" else "--without-readline")
+  ]
+  # nixpkgs on musl targets defaults to CFLAGS=-fPIE. That is incompatible with
+  # LDFLAGS=-no-pie that --enable-pma requests. Until gawk is fixed let's disable
+  # pma on affected targets. Can be dropped when patch is upstreamed:
+  #   https://lists.gnu.org/archive/html/bug-gawk/2023-01/msg00014.html
+  ++ lib.optionals (stdenv.hostPlatform.isMusl) [
+    "--disable-pma"
   ];
 
   makeFlags = [
