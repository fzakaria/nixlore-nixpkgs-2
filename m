From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: patches: reorganize and simplify
Date: Sat, 02 Sep 2023 01:31:20 +0000
Message-ID: <250496.c1703633398@nixpkgs.nixlore.dev>
In-Reply-To: <250496@nixpkgs.nixlore.dev>
References: <250496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250496#issuecomment-1703633398
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc49.cc` fails with

```
gcc> applying patch /nix/store/bqdcpm73hcngcsk8081ray23fznlah0h-libsanitizer-no-cyclades-9.patch
gcc> patching file libsanitizer/sanitizer_common/sanitizer_common_interceptors_ioctl.inc
gcc> Hunk #1 succeeded at 354 (offset -11 lines).
gcc> patching file libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.cc
gcc> Hunk #1 FAILED at 157.
gcc> Hunk #2 succeeded at 297 with fuzz 2 (offset -169 lines).
gcc> Hunk #3 succeeded at 654 with fuzz 2 (offset -178 lines).
gcc> 1 out of 3 hunks FAILED -- saving rejects to file libsanitizer/sanitizer_common/sanitizer_platform_limits_posix.cc.rej
```

applied
```
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 1d010600c0d4..26730dd89246 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -71,7 +71,7 @@ in
   }."${majorVersion}" or [])
 )
 ++ optional (atLeast12 && true) ./gnat-cflags-11.patch
-++ optional true (if atLeast12 then ./gcc-12-gfortran-driving.patch else ./gfortran-driving.patch)
+++ optional (!is49 && true) (if atLeast12 then ./gcc-12-gfortran-driving.patch else ./gfortran-driving.patch)
 ++ optional atLeast7 ./ppc-musl.patch
 ++ optional is12 ./12/lambda-ICE-PR109241.patch # backport ICE fix on ccache code
 ++ optional (atLeast9 && langD) ./libphobos.patch
```

to get a cleaner diff

![image](https://github.com/NixOS/nixpkgs/assets/56650223/6cb96471-3120-4b1d-bef8-49208decfee7)

A ordering issue?
