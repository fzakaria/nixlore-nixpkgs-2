From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs
Date: Wed, 11 Oct 2023 15:46:22 +0000
Message-ID: <259725.c1757994204@nixpkgs.nixlore.dev>
In-Reply-To: <259725@nixpkgs.nixlore.dev>
References: <259725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259725#issuecomment-1757994204
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or can we move llvm-config to the dev output? I think the same has been done on llvm.

https://github.com/NixOS/nixpkgs/blob/fccf04b6200b711977dbfe9a59e3356bfe768932/pkgs/development/compilers/llvm/15/llvm/default.nix#L379

Oh that's true. Now we can write `postInstall` as
```sh
mkdir -p $dev/bin bin-backup
mv $bin/bin/{fir,hls}tool $bin/bin/circt-* bin-backup
mv $bin/bin/* $dev/bin
mv bin-backup/* $bin/bin
```

But it may make `$dev` much larger, I doubt if circt-dev users need them.
