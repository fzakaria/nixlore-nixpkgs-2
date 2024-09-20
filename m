From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixStatic broken on aarch64-linux
Date: Fri, 20 Sep 2024 19:37:42 +0000
Message-ID: <209834.c2364501088@nixpkgs.nixlore.dev>
In-Reply-To: <209834@nixpkgs.nixlore.dev>
References: <209834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209834#issuecomment-2364501088
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with a new error now

`env: '/nix/store/k5q8vn5qlf1qppw00p7vzk751crq70vg-nix-static-aarch64-unknown-linux-musl-2.18.7/bin/nix': No such file or directory`

https://hydra.nixos.org/build/273110502/nixlog/2


```
> file /nix/store/k5q8vn5qlf1qppw00p7vzk751crq70vg-nix-static-aarch64-unknown-linux-musl-2.18.7/bin/nix
/nix/store/k5q8vn5qlf1qppw00p7vzk751crq70vg-nix-static-aarch64-unknown-linux-musl-2.18.7/bin/nix: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-aarch64.so.1, with debug_info, not stripped

ldd /nix/store/k5q8vn5qlf1qppw00p7vzk751crq70vg-nix-static-aarch64-unknown-linux-musl-2.18.7/bin/nix
	statically linked
```

`pkgsStatic.hello`

```
file ./result/bin/hello
./result/bin/hello: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked, not stripped

ldd ./result/bin/hello
    not a dynamic executable
```

Same results on cross
