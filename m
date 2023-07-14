From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mgt19937.typst-preview: 0.6.0 -> 0.6.1
Date: Fri, 14 Jul 2023 07:20:36 +0000
Message-ID: <243232.c1635413297@nixpkgs.nixlore.dev>
In-Reply-To: <243232@nixpkgs.nixlore.dev>
References: <243232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243232#issuecomment-1635413297
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand better, thanks for the explanation. This PR makes no sense then if `typst-ws` cannot be used without the extension.

This morning, I tried to fix the broken library linkage and I though that I succeeded at first, but nope.

Here's the log:

```
❯ ldd ~/.vscode/extensions/mgt19937.typst-preview/out/typst-ws
        linux-vdso.so.1 (0x00007fff77ec1000)
        libgcc_s.so.1 => /nix/store/4l1wp6kyi2yz7krzq8lmz8fb9i18yplf-gcc-12.3.0-libgcc/lib/libgcc_s.so.1 (0x00007f7ad6682000)
        libc.musl-x86_64.so.1 => /nix/store/1gcgfv9gx4f1hvqz4yc6krwpha3c40id-musl-1.2.3/lib/libc.musl-x86_64.so.1 (0x00007f7ad65cd000)
        libc.so.6 => /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/libc.so.6 (0x00007f7ad381a000)
        /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/ld-linux-x86-64.so.2 => /nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib64/ld-linux-x86-64.so.2 (0x00007f7ad66a5000)
❯ ~/.vscode/extensions/mgt19937.typst-preview/out/typst-ws
fish: Job 1, '~/.vscode/extensions/mgt19937.t…' terminated by signal SIGSEGV (Address boundary error)
❯ ~/.vscode/extensions/mgt19937.typst-preview/out/typst-ws --help
fish: Job 1, '~/.vscode/extensions/mgt19937.t…' terminated by signal SIGSEGV (Address boundary error)
~/C/d/nixos-x260 > master +268 -1 [x!+] ✘ 
```

Do you have any idea why it's failing?
