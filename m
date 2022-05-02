From: "kritzcreek" <kritzcreek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.14.7 -> 0.15.0
Date: Mon, 02 May 2022 21:37:08 +0000
Message-ID: <171001.c1115394510@nixpkgs.nixlore.dev>
In-Reply-To: <171001@nixpkgs.nixlore.dev>
References: <171001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171001#issuecomment-1115394510
X-GitHub-Login: kritzcreek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this derivation is downloading the released tarballs and those no longer depend on ncurses/libtinfo ([since 0.14.8](https://github.com/purescript/purescript/releases/tag/v0.14.8)) you should be able to drop that dependency from the [top of this file](https://github.com/cdepillabout/nixpkgs/blob/348084a9e6c676960e31cf7c12082441543ed611/pkgs/development/compilers/purescript/purescript/default.nix#L1).

```
~/code/tmp-purs15 is 📦 v1.0.0 via ⬢ v16.6.1
❯ ./node_modules/.bin/purs --version
0.15.0

~/code/tmp-purs15 is 📦 v1.0.0 via ⬢ v16.6.1
❯ ldd node_modules/.bin/purs
        linux-vdso.so.1 (0x00007ffc33bb9000)
        libz.so.1 => /lib/x86_64-linux-gnu/libz.so.1 (0x00007f4d3a0b3000)
        libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007f4d3a090000)
        librt.so.1 => /lib/x86_64-linux-gnu/librt.so.1 (0x00007f4d3a086000)
        libutil.so.1 => /lib/x86_64-linux-gnu/libutil.so.1 (0x00007f4d3a081000)
        libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x00007f4d3a07b000)
        libgmp.so.10 => /lib/x86_64-linux-gnu/libgmp.so.10 (0x00007f4d39ff7000)
        libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f4d39e03000)
        libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007f4d39cb4000)
        /lib64/ld-linux-x86-64.so.2 (0x00007f4d3a0e0000)
```

(Though I have very little clue about nix things, and don't have the setup to verify it locally)
