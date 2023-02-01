From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] stdenv: xgcc: partition header search path differently
Date: Wed, 01 Feb 2023 08:11:56 +0000
Message-ID: <213931.patch.1e331cfa2e5c@nixpkgs.nixlore.dev>
In-Reply-To: <213931@nixpkgs.nixlore.dev>
References: <213931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213931/commits/1e331cfa2e5c04c81bc59b15f45ded9af8e0707a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC searches for headers in:

  ${with_build_sysroot}${native_system_header_dir}

Ordinarily we set

  with_build_sysroot=/
  native_system_header_dir="${lib.getDev stdenv.cc.libc}/include"

This commit causes the `xgcc` stage-1 compiler (not the final
compiler) to use a slightly different partitioning:

  with_build_sysroot="${lib.getDev stdenv.cc.libc}"
  native_system_header_dir="/include"

The concatenated result is the same, but `sysroot` is much easier to
override.
---
 pkgs/stdenv/linux/default.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 85381de701b9..b0b027c9eb2e 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -343,6 +343,35 @@ in
             # in `xgcc` being copied to $prefix/bin/gcc).  So we imitate that.
             #
             pname = "x${a.pname}";
+
+            # Gcc will look for the C library headers in
+            #
+            #    ${with_build_sysroot}${native_system_header_dir}
+            #
+            # The ordinary gcc expression sets `--with-build-sysroot=/` and sets
+            # `native-system-header-dir` to `"${lib.getDev stdenv.cc.libc}/include`.
+            #
+            # Unfortunately the value of "--with-native-system-header-dir=" gets "burned in" to the
+            # compiler, and it is quite difficult to get the compiler to change or ignore it
+            # afterwards.  On the other hand, the `sysroot` is very easy to change; you can just pass
+            # a `--sysroot` flag to `gcc`.
+            #
+            # So we override the expression to remove the default settings for these flags, and
+            # replace them such that the concatenated value will be the same as before, but we split
+            # the value between the two variables differently: `--native-system-header-dir=/include`,
+            # and `--with-build-sysroot=${lib.getDev stdenv.cc.libc}`.
+            #
+            configureFlags =
+              (builtins.filter
+                (f: !(
+                  lib.hasPrefix "--with-native-system-header-dir=" f ||
+                  lib.hasPrefix "--with-build-sysroot=" f
+                ))
+                (a.configureFlags or []))
+              ++ [
+                "--with-native-system-header-dir=/include"
+                "--with-build-sysroot=${lib.getDev final.stdenv.cc.libc}"
+              ];
           });
       };
     })
