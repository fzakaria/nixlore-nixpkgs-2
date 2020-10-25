From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signumone-ks: init at 3.1.2
Date: Sun, 25 Oct 2020 00:41:29 +0000
Message-ID: <101607.r516316199@nixpkgs.nixlore.dev>
In-Reply-To: <101607@nixpkgs.nixlore.dev>
References: <101607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101607#pullrequestreview-516316199
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution. This doesn't look too bad overall.

But I can't see how the resulting binary is supposed to work on a NixOS system.
```
$ ldd /nix/store/7lirmmw1ii79h8k4gb881j36pyqq2qp7-signumone-ks-3.1.2/bin/SignumOne-KS
	linux-vdso.so.1 (0x00007ffe9b4eb000)
	libdl.so.2 => /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/libdl.so.2 (0x00007f3356c03000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/libm.so.6 (0x00007f3356ac0000)
	libgcc_s.so.1 => /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/libgcc_s.so.1 (0x00007f3356aa6000)
	libc.so.6 => /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/libc.so.6 (0x00007f33568e5000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib64/ld-linux-x86-64.so.2 (0x00007f3356c0a000)
```

You likely want to apply `patchelf` via something like the `autoPatchelfHook`. This will take all the `buildInputs` and replace references to them in the output binary so they are properly pointing into the nix store.

Feel free to ping me if you need further information.
