From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig 0.10.1: SIGILL on SSE4a instruction insertq
Date: Fri, 03 Feb 2023 23:01:45 +0000
Message-ID: <214356.c1416506392@nixpkgs.nixlore.dev>
In-Reply-To: <214356@nixpkgs.nixlore.dev>
References: <214356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214356#issuecomment-1416506392
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my Zen 3 machine, Nix' Zig works fine. I can reproduce the bug by using qemu:

```
$ nix --extra-experimental-features flakes --extra-experimental-features nix-command run github:NixOS/nixpkgs/006c3bd4dd2f5d1d2094047f307cbf9e2b73d9c5#zig -- build-exe -O ReleaseFast hello.zig  
$ qemu-x86_64-static -cpu Broadwell-v2 ./hello
qemu: uncaught target signal 4 (Illegal instruction) - core dumped
zsh: illegal hardware instruction (core dumped)  qemu-x86_64-static -cpu Broadwell-v2 ./hello
```

Adding `-mcpu baseline` to the `zig build-exe` command makes it run without error under qemu.

Now to figure out a good fix...
