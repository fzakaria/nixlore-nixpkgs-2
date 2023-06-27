From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.texlive.binaries: init
Date: Tue, 27 Jun 2023 16:11:37 +0000
Message-ID: <239804.c1609832232@nixpkgs.nixlore.dev>
In-Reply-To: <239804@nixpkgs.nixlore.dev>
References: <239804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239804#issuecomment-1609832232
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> luajit is not enabled for aarch64-linux, or something like that?

We build luajittex for aarch64-linux; it is only disabled for riscv and ppc64,

I can reproduce the failure on a native aarch64 machine (rk3399), but it works fine in binfmt-qemu-aarch64. On the aarch64 machine, it fails with
```
❯ /nix/store/cc5j3760zxcbv7ln4gr38dhh7ry0q4ir-texlive-core-big.bin-2022-luajittex/bin/texluajitc --help
luajit: bad light userdata pointer
```

Edit: Looks like this is a well-known luajit issue thas has [been fixed upstream in 2020](https://github.com/LuaJIT/LuaJIT/commit/e9af1ab). But LuaJIT has't had a release or even a beta release since then and texlive vendors an older version (probably the last beta release?). 
\*sigh\*
