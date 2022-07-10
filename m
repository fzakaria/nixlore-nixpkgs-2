From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Sun, 10 Jul 2022 13:45:53 +0000
Message-ID: <178256.c1179732095@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1179732095
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*insert mandatory grmbling about linux build taking way too long because too many options are compiled in, and the usual difficulties to reproduce something manually after checking it fails in nix-build*

with that out of the way, it looks like a bug in our build of pahole 32bit builds.
```
/tmp/linux-5.15.52/build$ LLVM_OBJCOPY="objcopy" /nix/store/8fcywp2fd8zsx65b5kp94z0392drbgdy-pahole-1.23/bin/pahole/bin/pahole -J --btf_base vmlinux arch/x86/crypto/aesni-intel.ko
bash: /nix/store/8fcywp2fd8zsx65b5kp94z0392drbgdy-pahole-1.23/bin/pahole/bin/pahole: Not a directory

$ nix-store -qR /nix/store/8fcywp2fd8zsx65b5kp94z0392drbgdy-pahole-1.23/bin/pahole
/nix/store/7z2mlf9jqp7fpbb3wib75xdlgfi3bgy4-libunistring-1.0
/nix/store/nkvwq9wn2qv8gz2zxfdprdxdm4nfg93x-libidn2-2.3.2
/nix/store/pp1yzf2flqnjm02jnjcgxhx015bhmi9j-glibc-2.34-210
/nix/store/1y304j4nrcg4azbcfgsinjk5sbfyn807-libelf-0.8.13
/nix/store/4v7kprliykhgfm6r2y2amdr14qxpmlam-bzip2-1.0.6.0.2
/nix/store/6xx7safscsa8bmam6xawxngjh3fb9zk5-bash-5.1-p16
/nix/store/gxmvhzsi0nm17nlmpnvn7k3ycx6bbsgz-gcc-10.4.0-lib
/nix/store/n68dgb3rk2k51h22fmlf6jl3w61fax7w-zstd-1.5.2
/nix/store/p77ikss2xc161g0ahpixrq07nlg14ivs-zlib-1.2.12
/nix/store/wnxn3hjs1qa9nzvv06yc1j8ammjv3i0d-xz-5.2.5
/nix/store/gcm65k6iiw7yfbx53gpwqbajgcsv74bj-elfutils-0.187
/nix/store/nv146a9jbpqfxfch9g093pkcmhms1fl5-libbpf-0.7.0
/nix/store/8fcywp2fd8zsx65b5kp94z0392drbgdy-pahole-1.23

$ file /nix/store/8fcywp2fd8zsx65b5kp94z0392drbgdy-pahole-1.23/bin/pahole
/nix/store/8fcywp2fd8zsx65b5kp94z0392drbgdy-pahole-1.23/bin/pahole: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/pp1yzf2flqnjm02jnjcgxhx015bhmi9j-glibc-2.34-210/lib/ld-linux.so.2, for GNU/Linux 2.6.32, not stripped

```
with 64 bit version in same source tree it works:
```
/tmp/linux-5.15.52/build$ LLVM_OBJCOPY="objcopy" /nix/store/h6kzgddq80l5pkwgpi5x7hwwk73gyd1w-pahole-1.23//bin/pahole -J --btf_base vmlinux arch/x86/crypto/aesni-intel.ko
<no output, OK>

$ nix-store -qR /nix/store/h6kzgddq80l5pkwgpi5x7hwwk73gyd1w-pahole-1.23/
/nix/store/gi4zwjfcyqqwzzj6d76a1adfdzlrscjc-libunistring-1.0
/nix/store/fsxbvxgyycq9qh5bzkij573mj75hq7wp-libidn2-2.3.2
/nix/store/k56d9sk88pvrqhvwpa6msdf8gpwnimf6-glibc-2.34-210
/nix/store/34qw97f3h3rn5mrmq7l051g7ykyclg6x-libelf-0.8.13
/nix/store/3j18grljsyy4nxc078g00sy4cx6cf16g-bash-5.1-p16
/nix/store/hcdak2r7n3g850iw1hmhiasi0nzchdw8-zlib-1.2.12
/nix/store/6cq8w5jnib2pc9mcjb0ik59zyj1ysbz7-libbpf-0.7.0
/nix/store/bym6162f9mf4qqsr7k9d73526ar176x4-gcc-11.3.0-lib
/nix/store/p6vws9zzv997asjmrnyc33v9xiw5pjyr-xz-5.2.5
/nix/store/qh3ggnnzs34i3xmcvxbf3zr1504mmlbw-zstd-1.5.2
/nix/store/v014j9fmgn14jb7clkqy0a6n61nxapdw-bzip2-1.0.6.0.2
/nix/store/n4rvn2x09wkad3cjmikdk85g3ybd4pvq-elfutils-0.187
/nix/store/h6kzgddq80l5pkwgpi5x7hwwk73gyd1w-pahole-1.23

$ file /nix/store/h6kzgddq80l5pkwgpi5x7hwwk73gyd1w-pahole-1.23/bin/pahole
/nix/store/h6kzgddq80l5pkwgpi5x7hwwk73gyd1w-pahole-1.23/bin/pahole: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/k56d9sk88pvrqhvwpa6msdf8gpwnimf6-glibc-2.34-210/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```
the interesting part is that 32bit version of pahole works with 64bit binaries, it's only 32bit+32bit that seems broken?

Anyway, I've sent a mail to dwarves@, the thread is visible here: https://lore.kernel.org/dwarves/YsrXjggSxfe2U7Oz@codewreck.org/T/#u
