From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update doc/stdenv/cross-compilation.chapter.md
Date: Sun, 03 Jul 2022 18:11:30 +0000
Message-ID: <180030.patch.c3d8109a7cbb@nixpkgs.nixlore.dev>
In-Reply-To: <180030@nixpkgs.nixlore.dev>
References: <180030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180030/commits/c3d8109a7cbb71d74124bf64e60ada439d189183
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 doc/stdenv/cross-compilation.chapter.md | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index af94a9866814..2d03f876b112 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -44,9 +44,27 @@ The exact schema these fields follow is a bit ill-defined due to a long and conv
 
 `config`
 
-: This is a 3-, 4-, or 5- component shorthand for the platform.  Examples of this would be `x86_64-unknown-linux-gnux32`, `aarch64-apple-darwin14`, and `mips64el-unknown-linux-muslabin32`.  This is a standard format [pioneered by autoconf](https://www.gnu.org/software/autoconf/manual/autoconf-2.65/html_node/System-Type.html#System-Type) and [adopted by LLVM](https://clang.llvm.org/docs/CrossCompilation.html#target-triple).
-
-In the 5-part form, this corresponds to `[cpu]-[vendor]-[os]-[libc][abi]`; note that there is no hyphen separating the `[libc]` field from the `[abi]` field. This format is strictly more informative than the "Nix system double", the format used by the nix interpreter.  This needs a better name than `config`!
+: This is a 3-, 4-, or 5-component shorthand for the platform.
+ 
+  Format:
+  
+  - `[cpu]-[vendor]-[os]`
+  - `[cpu]-[vendor]-[os]-[abi]`
+  - `[cpu]-[vendor]-[os]-[libc][abi]`
+
+  :::{.note}
+  There is no hyphen separating the `[libc]` field from the `[abi]` field.
+  :::  
+
+  Examples:
+  
+  - `aarch64-apple-darwin14`
+  - `x86_64-unknown-linux-gnux32`
+  - `mips64el-unknown-linux-muslabin32`
+  
+  This is a standard format [pioneered by autoconf](https://www.gnu.org/software/autoconf/manual/autoconf-2.65/html_node/System-Type.html#System-Type) and [adopted by LLVM](https://clang.llvm.org/docs/CrossCompilation.html#target-triple).
+  It is strictly more informative than the platform string `[cpu]-[os]` used by Nix.
+  <!-- TODO: link to a specification of the platform string used by Nix in the Nix manual, once such a thing exists -->
 
 This field should be *canonicalized*.  The rules for canonicalizing a tuple are kept in the `config.sub` file in the source code for `gnu-config`.
 
