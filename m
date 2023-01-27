From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-support/cc-wrapper:_pass_in_non-existent_?= =?utf-8?q?--sysroot=3D_to_untangle=E2=80=A6?=
Date: Fri, 27 Jan 2023 00:21:42 +0000
Message-ID: <210004.c1405850052@nixpkgs.nixlore.dev>
In-Reply-To: <210004@nixpkgs.nixlore.dev>
References: <210004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210004#issuecomment-1405850052
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, include order did change and broke `#include_next`.

On FHS systems include order is:

```
 /usr/lib/gcc/x86_64-pc-linux-gnu/12/include
 /usr/lib/gcc/x86_64-pc-linux-gnu/12/include-fixed
 /usr/include
 include
 ./arch/sandbox/include
```

(libc includes come before `-idirafter` ones)

On `staging-next`:

```
 /run/current-system/sw/include
 /nix/store/g7z994p16v096ryq0ic1jmgywcylhq40-ncurses-6.4-dev/include
 /nix/store/7ksr2nxylzg7ni895vhyw7ia2qbg2c9d-dtc-1.6.1/include
 /nix/store/76c2420qdy7gg4pdvspvsafxnpwp1qm1-flex-2.6.4/include
 /nix/store/7pg5j6k1m9y2bn2hr05j0v4nasq23xmr-openssl-3.0.7-dev/include
 /nix/store/m0kcrs788zwc6mp3qalfdyzlkw999dhm-python3-3.10.9-env/include
 /nix/store/l68yk5n1nz6qxck1f0b4zbcmbcvi8px8-util-linux-minimal-2.38.1-dev/include
 /nix/store/bycbddw4j1nkf3nipwi0qlkpfh0h2z5w-gnutls-3.7.8-dev/include
 /nix/store/ain09ii77w4c006y2y1852g36mva7haa-nettle-3.8.1-dev/include
 /nix/store/4j2zssk8nq7alxhqpna9ps6hxz0fmi8m-gmp-with-cxx-6.2.1-dev/include
 /nix/store/v1nxrwb4ls09sbbrwlkgxs7dlw8paksh-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include
 /nix/store/v1nxrwb4ls09sbbrwlkgxs7dlw8paksh-gcc-11.3.0/include
 /nix/store/v1nxrwb4ls09sbbrwlkgxs7dlw8paksh-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include-fixed
 include
 ./arch/sandbox/include
 /nix/store/nasgvbblxi25r6y1s82il4m0m4ghib68-glibc-2.35-224-dev/include
```

(libc includes come after `-idirafter` ones).

Should be easy to workaround just for u-boot. I'll propose u-boot specific fix tomorrow morning.
