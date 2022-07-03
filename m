From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] doc/stdenv/cross-compilation.chapter.md: explain tuples
Date: Sun, 03 Jul 2022 18:11:23 +0000
Message-ID: <180030.patch.4c59f4414c50@nixpkgs.nixlore.dev>
In-Reply-To: <180030@nixpkgs.nixlore.dev>
References: <180030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180030/commits/4c59f4414c50d634197fa8b195c73cd7c48bf2af
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adjusts the documentation for the `config` field of
`{host,build,target}Platform` in the following ways:

1. It clarifieds that stdenv uses multiarch tuples, which are the same
   thing as autoconf tuples except for two cases involving 32-bit
   architectures where autoconf tuples are ambiguous.

2. It mentions and gives examples of the 5-field form for tuples,
   which include both a `libc` and an `abi`.

3. It documents that this field should be canonicalized, and explains
   where to find the canonicalization rules.
---
 doc/stdenv/cross-compilation.chapter.md | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 7b8f2b4ce6cd..60bfdf712e8b 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -44,7 +44,14 @@ The exact schema these fields follow is a bit ill-defined due to a long and conv
 
 `config`
 
-: This is a 3- or 4- component shorthand for the platform. Examples of this would be `x86_64-unknown-linux-gnu` and `aarch64-apple-darwin14`. This is a standard format called the "LLVM target triple", as they are pioneered by LLVM. In the 4-part form, this corresponds to `[cpu]-[vendor]-[os]-[abi]`. This format is strictly more informative than the "Nix host double", as the previous format could analogously be termed. This needs a better name than `config`!
+: This is a 3-, 4-, or 5- component shorthand for the platform.  Examples of this would be `x86_64-unknown-linux-gnux32`, `aarch64-apple-darwin14`, and `mips64el-unknown-linux-muslabin32`.  This is a standard format called the "[multiarch tuple](https://wiki.debian.org/Multiarch/Tuples)", as [pioneered by autoconf](https://www.gnu.org/software/autoconf/manual/autoconf-2.65/html_node/System-Type.html#System-Type), [disambiguated to create multiarch](https://wiki.debian.org/Multiarch/Tuples#Used_solution), and adopted by LLVM.  In the 5-part form, this corresponds to `[cpu]-[vendor]-[os]-[libc][abi]`; note that there is no hyphen separating the `[libc]` field from the `[abi]` field. This format is strictly more informative than the "Nix host double", as the previous format could analogously be termed.  This needs a better name than `config`!
+
+"Multiarch tuple" means exactly the same thing as "autoconf tuple" except in [two specific cases](https://wiki.debian.org/Multiarch/Tuples) dealing with 32-bit architectures:
+
+1. Autoconf has multiple `[cpu]` fields for 32-bit x86 systems (`i386-`, `i486-`, `i586-`, and `i686-`).  Multiarch uses `i386-` for all of them.
+2. The 32-bit ARM ABI for systems with hardware floating point is incompatible with the ABI for systems without floating point.  Autoconf tuples use the same tuples (`arm-*-*eabi`) for both of these ABIs; multiarch distinguishes between them as `arm-*-*eabi` and `arm-*-*eabihf`.
+
+This field should be *canonicalized*.  The rules for canonicalizing a tuple are kept in the `config.guess` file in the source code for `autoconf`.
 
 `parsed`
 
