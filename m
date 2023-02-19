From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix building foreign toolchain on aarch64-darwin
Date: Sun, 19 Feb 2023 14:54:19 +0000
Message-ID: <217058.c1436009575@nixpkgs.nixlore.dev>
In-Reply-To: <217058@nixpkgs.nixlore.dev>
References: <217058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217058#issuecomment-1436009575
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on aarch64 Ventura 13.0 too, worrying that it works for me and not you. Are you sure you are building it at this PR's nixpkgs commit? I am building derivation `/nix/store/vdhp6m366jwfyk39arjyhpw0qs6i53qq-simavr-1.7.drv`

You can fix the flags issue in a shell by adding something like
```
shellHook = ''
  # unbreak nixpkgs-wrapped compilers on Darwin
  export NIX_CFLAGS_COMPILE_FOR_TARGET=
  export NIX_CFLAGS_COMPILE=
'';
```
to a `pkgs.mkShell` (or manually running the above commands). There might be a better way to solve that issue globally that someone more familiar with the guts of nixpkgs can contribute.
