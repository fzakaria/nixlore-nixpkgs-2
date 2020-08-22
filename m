From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: fixup musl support
Date: Sat, 22 Aug 2020 21:29:59 +0000
Message-ID: <96012.c678697104@nixpkgs.nixlore.dev>
In-Reply-To: <96012@nixpkgs.nixlore.dev>
References: <96012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96012#issuecomment-678697104
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too sure I understand the question. When you try to install pkgsStatic.pciutils it will fail with:
```
nix/store/vy5mz1gxn965wjjw20b3dw0c1px1503j-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/p52ckxpv12wbnppl85qzwhpccs5zr53q-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0/lib/gcc/x86_64-unknown-linux-musl/9.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/vy5mz1gxn965wjjw20b3dw0c1px1503j-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/p52ckxpv12wbnppl85qzwhpccs5zr53q-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0/lib/gcc/x86_64-unknown-linux-musl/9.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/vy5mz1gxn965wjjw20b3dw0c1px1503j-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/p52ckxpv12wbnppl85qzwhpccs5zr53q-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0/lib/gcc/x86_64-unknown-linux-musl/9.3.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
/nix/store/vy5mz1gxn965wjjw20b3dw0c1px1503j-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/p52ckxpv12wbnppl85qzwhpccs5zr53q-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0/lib/gcc/x86_64-unknown-linux-musl/9.3.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
/nix/store/vy5mz1gxn965wjjw20b3dw0c1px1503j-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: final link failed: nonrepresentable section on output
/nix/store/vy5mz1gxn965wjjw20b3dw0c1px1503j-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: final link failed: nonrepresentable section on output
```

I have binary that depends on pciutils which I'm trying to build statically. As far as I understand, the "is this a static build" switch is `stdenv.hostPlatform.isMusl`. I might be missing something.
