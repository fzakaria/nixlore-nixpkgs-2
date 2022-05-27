From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeBinaryWrapper produces binaries for build instead of host
Date: Fri, 27 May 2022 23:43:07 +0000
Message-ID: <175045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175045
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

making a pr fixing cross compilation for some things and found this
```
$ file .xdt-csource-wrapped
.xdt-csource-wrapped: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/5gg0aph41cj424z5glbibq5381943his-glibc-aarch64-unknown-linux-gnu-2.34-210/lib/ld-linux-aarch64.so.1, for GNU/Linux 2.6.32, not stripped
$ file xdt-csource
xdt-csource: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped
```

```
nix-repl> pkgsCross.aarch64-multiplatform.stdenv.cc
«derivation /nix/store/hdsxwz94k248f1wmc2npfz8s2qq6c65p-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.3.0.drv»

nix-repl> stdenv.cc
«derivation /nix/store/bl5y9zix1vsdiq6q0lxypggsahb65np5-gcc-wrapper-11.3.0.drv»
```

https://github.com/NixOS/nixpkgs/blob/dbd004ea9bee830402aa410c6b8a0a493efa454b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix#L17

@ncfavier @bergkvist @milahu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175045
