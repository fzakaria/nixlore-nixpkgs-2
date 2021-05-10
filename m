From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goss: init at 0.3.16
Date: Mon, 10 May 2021 14:59:33 +0000
Message-ID: <121497.c836805667@nixpkgs.nixlore.dev>
In-Reply-To: <121497@nixpkgs.nixlore.dev>
References: <121497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121497#issuecomment-836805667
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to be a bit overly verbose with my thoughts here to give you an idea what I was thinking:
Why does it need to be static:
I can understand the goss release has to be static so it can be copied into containers just fine and used on a range of machines but due to the way nixpkgs builds things a dynamically linked binary is essentially static:

```
λ ldd ./result/bin/goss
	linux-vdso.so.1 (0x00007fff8f2da000)
	libpthread.so.0 => /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libpthread.so.0 (0x00007f0c92560000)
	libc.so.6 => /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc.so.6 (0x00007f0c9239f000)
	/nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/ld-linux-x86-64.so.2 => /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib64/ld-linux-x86-64.so.2 (0x00007f0c92583000)
```

I guess we can expect nix users might also want to copy their local goss into containers rather than copying in a static one off github (in which case the `/nix/store` links wont exist)
And I guess the `dgoss` and `kgoss` scripts work off this principal 
https://github.com/aelsabbahy/goss/blob/master/extras/dgoss/dgoss#L77-L78
https://github.com/aelsabbahy/goss/blob/master/extras/kgoss/kgoss#L53-L64

TL;DR in this case it's a good reason to also statically compile, but it's not always necessary to copy the upstream release exactly

Also in this case (and with many go binaries) it's actually slightly smaller when statically compiled because it doesn't really link to much: `10580` before -> `10540` after
