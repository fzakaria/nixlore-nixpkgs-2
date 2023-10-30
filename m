From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Mon, 30 Oct 2023 16:19:45 +0000
Message-ID: <256324.rc1376491970@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1376491970
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/backendStdenv.nix b/pkgs/development/cuda-modules/backendStdenv.nix
> @@ -0,0 +1,43 @@
> [...]
> +  gccMajorVersion = nvccCompatibilities.${cudaVersion}.gccMaxMajorVersion;
> +  # We use buildPackages (= pkgsBuildHost) because we look for a gcc that
> +  # runs on our build platform, and that produces executables for the host
> +  # platform (= platform on which we deploy and run the downstream packages).
> +  # The target platform of buildPackages.gcc is our host platform, so its
> +  # .lib output should be the libstdc++ we want to be writing in the runpaths
> +  # Cf. https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164564576
> +  nixpkgsCompatibleLibstdcxx = buildPackages.gcc.cc.lib;

```nix
nixpkgsCompatibleLibstdcxx = buildPackages.gcc.cc.lib.overrideAttrs (oldAttrs: {
    patches = (oldAttrs.patches or []) ++ [
      ./glibc-patch.diff
    ];
  });
```
Maybe with a patch like this?
```diff
diff --git a/sysdeps/aarch64/fpu/bits/math-vector.h b/sysdeps/aarch64/fpu/bits/math-vector.h
index 7c200599c1..fe44722fad 100644
--- a/sysdeps/aarch64/fpu/bits/math-vector.h
+++ b/sysdeps/aarch64/fpu/bits/math-vector.h
@@ -25,17 +25,17 @@
 /* Get default empty definitions for simd declarations.  */
 #include <bits/libm-simd-decl-stubs.h>
 
-#if __GNUC_PREREQ(9, 0)
+#if __GNUC_PREREQ(9, 0) && !__CUDACC__
 #  define __ADVSIMD_VEC_MATH_SUPPORTED
 typedef __Float32x4_t __f32x4_t;
 typedef __Float64x2_t __f64x2_t;
-#elif __glibc_clang_prereq(8, 0)
+#elif __glibc_clang_prereq(8, 0) && !__CUDACC__
 #  define __ADVSIMD_VEC_MATH_SUPPORTED
 typedef __attribute__ ((__neon_vector_type__ (4))) float __f32x4_t;
 typedef __attribute__ ((__neon_vector_type__ (2))) double __f64x2_t;
 #endif
 
-#if __GNUC_PREREQ(10, 0) || __glibc_clang_prereq(11, 0)
+#if (__GNUC_PREREQ(10, 0) || __glibc_clang_prereq(11, 0)) && !__CUDACC__
 #  define __SVE_VEC_MATH_SUPPORTED
 typedef __SVFloat32_t __sv_f32_t;
 typedef __SVFloat64_t __sv_f64_t;
```
