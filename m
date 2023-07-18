From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-final-gcc: Cross-compiled libgcc_s.so.1 retains debug info
Date: Tue, 18 Jul 2023 07:50:57 +0000
Message-ID: <243642.c1639692739@nixpkgs.nixlore.dev>
In-Reply-To: <243642@nixpkgs.nixlore.dev>
References: <243642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243642#issuecomment-1639692739
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, I think that's just because `glibc` and `glibcCross` are different, which I think is intentional?

There's still an issue though: some packages depend on 2 different versions of libgcc. I've been trying out aarch64 just to confirm it's not specific to armv7:
```console
$ git checkout 45ae0efbbce2aada6d5e8de6ace0c803b08ac9c7
$ nix path-info -r .#pkgsCross.aarch64-multiplatform.gmp | grep libgcc
/nix/store/ifwgjiqa6rwdw8r1y4qimmc53p79709h-aarch64-unknown-linux-gnu-stage-static-gcc-12.3.0-libgcc
/nix/store/1h43z24ir2vra4gw86w0xjvnn2p0rx5x-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0-libgcc
```

Targets built with `pkgsCross.*.stdenv.cc.cc` will depend on `pkgsCross.*.glibcCross`, which depends on `pkgsCross.*.glibcCross.stdenv.cc.cc.libgcc`:
```console
$ nix why-depends --precise .#pkgsCross.aarch64-multiplatform.gmp .#pkgsCross.aarch64-multiplatform.glibcCross.stdenv.cc.cc.libgcc
/nix/store/gdvhfnbc026pg7dfqglyx5w3w7gvckwp-gmp-with-cxx-aarch64-unknown-linux-gnu-6.2.1
    → /nix/store/zpg16bg1f84p0gydkkbj0qi9nzy6vcj3-glibc-aarch64-unknown-linux-gnu-2.37-8
        → /nix/store/ifwgjiqa6rwdw8r1y4qimmc53p79709h-aarch64-unknown-linux-gnu-stage-static-gcc-12.3.0-libgcc
└───lib/libgmp.so.10.4.1: …gmp.so.10.GLIBC_2.17./nix/store/zpg16bg1f84p0gydkkbj0qi9nzy6vcj3-glibc-aarch64-unknown-linux-gnu…
    └───lib/ld-linux-aarch64.so.1: …inux-gnu-2.37-8/lib/./nix/store/ifwgjiqa6rwdw8r1y4qimmc53p79709h-aarch64-unknown-linux-gnu-stage…
```
This appears to be due to [`user-defined-trusted-dirs`](https://github.com/NixOS/nixpkgs/blob/45ae0efbbce2aada6d5e8de6ace0c803b08ac9c7/pkgs/development/libraries/glibc/default.nix#L94) - maybe `glibcCross.stdenv.cc.cc.libgcc` should be undefined?

On the other hand, if the target has a direct dependency on `libgcc_s`, it will use the one in `pkgsCross.*.stdenv.cc.cc.libgcc`:
```console
$ nix why-depends --precise .#pkgsCross.aarch64-multiplatform.gmp .#pkgsCross.aarch64-multiplatform.stdenv.cc.cc.libgcc
/nix/store/gdvhfnbc026pg7dfqglyx5w3w7gvckwp-gmp-with-cxx-aarch64-unknown-linux-gnu-6.2.1
    → /nix/store/l0sdij8qgssss4pdqbqmqp8ja0fa90ql-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0-lib
        → /nix/store/1h43z24ir2vra4gw86w0xjvnn2p0rx5x-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0-libgcc
└───lib/libgmpxx.so.4.6.1: …-linux-gnu-6.2.1/lib:/nix/store/l0sdij8qgssss4pdqbqmqp8ja0fa90ql-aarch64-unknown-linux-gnu-stage…
    └───aarch64-unknown-linux-gnu/lib/libgcc_s.so -> /nix/store/1h43z24ir2vra4gw86w0xjvnn2p0rx5x-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0-libgcc/lib/libgcc_s.so
```

I think this is separate from the stripping issue though, since `pkgsCross.*.glibcCross.stdenv.cc.cc.libgcc` doesn't have unneeded dependencies. If you agree it's a bug I can make a new issue for this.
