From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 30 Mar 2023 20:43:33 +0000
Message-ID: <207115.c1490926650@nixpkgs.nixlore.dev>
In-Reply-To: <207115@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#issuecomment-1490926650
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failures I'm now seeing on the staging branch are things that I don't think could be caused by this PR:

```
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-12.2.0/gcc/lto/Make-lang.in:96: lto1] Error 1
make[3]: *** Waiting for unfinished jobs....
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-12.2.0/gcc/cp/Make-lang.in:136: cc1plus] Error 1
make[3]: *** Waiting for unfinished jobs....
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-12.2.0/gcc/lto/Make-lang.in:96: lto1] Error 1
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-12.2.0/gcc/lto/Make-lang.in:102: lto-dump] Error 1
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-12.2.0/gcc/c/Make-lang.in:87: cc1] Error 1
rm gcc.pod
make[3]: Leaving directory '/build/build/gcc'
make[2]: *** [Makefile:4961: all-stage1-gcc] Error 2
make[2]: Leaving directory '/build/build'
make[1]: *** [Makefile:25612: stage1-bubble] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:25949: bootstrap] Error 2
error: builder for '/nix/store/sm9v2r9qsnidajynb21xc73ggl2w23j9-gfortran-12.2.0.drv' failed with exit code 2;
       last 10 log lines:
       > make[3]: *** [../../gcc-12.2.0/gcc/lto/Make-lang.in:102: lto-dump] Error 1
       > collect2: error: ld returned 1 exit status
       > make[3]: *** [../../gcc-12.2.0/gcc/c/Make-lang.in:87: cc1] Error 1
       > rm gcc.pod
       > make[3]: Leaving directory '/build/build/gcc'
       > make[2]: *** [Makefile:4961: all-stage1-gcc] Error 2
       > make[2]: Leaving directory '/build/build'
       > make[1]: *** [Makefile:25612: stage1-bubble] Error 2
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:25949: bootstrap] Error 2
       For full logs, run 'nix log /nix/store/sm9v2r9qsnidajynb21xc73ggl2w23j9-gfortran-12.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/9ilxr4qw168x8gxhn5pna3fvp6dkw5nw-gfortran-wrapper-12.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c64c4jb4iplgh6ffks9gk2wwjfm46ls3-python3.10-numpy-1.24.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7w1bcry5fmdxlxbp96r2rqlkrcscx4gs-python3.10-scipy-1.10.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9qnsyw74vpd8w2pwjmqx163px1gc5zv3-python3.10-fonttools-4.38.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k3yinhpm0364llmqk514z24y7blacvq7-python3.10-pillow-9.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0ymza05gqcanw14r0fb8127vdzngwl52-liberation-fonts-2.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zvq7hb7p5lc8aqapl0fqiymgp59qj3rb-python3.10-qrcode-7.4.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jv2chndjkvbks3hiij1419xnqq7x8dpd-freeipa-4.10.1.drv' failed to build
```
