From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.vte: fix build
Date: Sun, 02 Oct 2022 19:31:36 +0000
Message-ID: <193930.c1264716206@nixpkgs.nixlore.dev>
In-Reply-To: <193930@nixpkgs.nixlore.dev>
References: <193930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193930#issuecomment-1264716206
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the musl + clang failure is the following: meson compiles a test program with `--std=gnu11`, encounters `error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]` and aborts.

This can be fixed either by
 
```
NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";
```

or by

```
  hardeningDisable = [ "pie" ];
```

or by switching to gcc stdenv for musl (would not recommend since that won't work on aarch64+musl)
