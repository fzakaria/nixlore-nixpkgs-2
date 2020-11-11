From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUDA compiler fails when including CPU vector intrinsic headers
Date: Wed, 11 Nov 2020 08:03:43 +0000
Message-ID: <103415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103415
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Including CPU-specific vector intrinsic headers from CUDA code causes compilation failures. I suspect this is due to some incompatibility between NVCC and the underlying GCC.

**To Reproduce**
```bash
nix-shell -p cudatoolkit
echo '#include <x86intrin.h>' > test.cu
nvcc -c test.cu
```
**Expected behavior**
No output, return status 0 - as expected with system-installed (non-nix) CUDA Toolkit.

**Actual behavior**
```
/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512fintrin.h(1761): error: identifier "__builtin_ia32_sqrtsd_round" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512fintrin.h(1770): error: identifier "__builtin_ia32_sqrtss_round" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512fintrin.h(2728): error: identifier "__builtin_ia32_scalefsd_round" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512fintrin.h(2737): error: identifier "__builtin_ia32_scalefss_round" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512fintrin.h(11265): error: identifier "__builtin_ia32_scalefsd_round" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512fintrin.h(11274): error: identifier "__builtin_ia32_scalefss_round" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512dqintrin.h(1163): error: identifier "__builtin_ia32_reducesd" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512dqintrin.h(1171): error: identifier "__builtin_ia32_reducess" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512dqintrin.h(1179): error: identifier "__builtin_ia32_rangesd128_round" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512dqintrin.h(1189): error: identifier "__builtin_ia32_rangess128_round" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512dqintrin.h(1198): error: identifier "__builtin_ia32_rangesd128_round" is undefined

/nix/store/h3fcapyn8bbq88w8b8svzapdg8lswd79-gcc-7.5.0/lib/gcc/x86_64-unknown-linux-gnu/7.5.0/include/avx512dqintrin.h(1207): error: identifier "__builtin_ia32_rangess128_round" is undefined

12 errors detected in the compilation of "/run/user/1010/tmpxft_000157b0_00000000-6_test.cpp1.ii".
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**
No maintainer listed - cc recent updaters @matthewbauer @Ma27 @tomberek @andir

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-108-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(rburns): `"nixpkgs-21.03pre251181.dd1b7e377f6"`
 - nixpkgs: `/home/rburns/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103415
