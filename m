From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc_multi: match output ordering of glibc
Date: Sun, 29 May 2022 16:23:28 +0000
Message-ID: <175305.c1140481635@nixpkgs.nixlore.dev>
In-Reply-To: <175305@nixpkgs.nixlore.dev>
References: <175305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175305#issuecomment-1140481635
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, where does it differ? Over longer term, perhaps we should fix that for better uniformity?
> 
> Quick try on master:
> 
> ```
> nix-repl> toString stdenv.cc.libc              
> "/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210"
> 
> nix-repl> toString (lib.getLib stdenv.cc.libc)
> "/nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210"
> ```

virtualbox uses `stdenv_32bit`  and glibc_multi has its outputs ordered differently from glibc

the reason glibc has out as its default output and not bin is because of a exception made in [`e065baa` (#14766)](https://github.com/NixOS/nixpkgs/pull/14766/commits/e065baafba77424066e959758681bbcc62c335f7)

```
nix-repl> glibc.outputName
"out"

nix-repl> glibc_multi.outputName
"bin"

nix-repl> glibc.outputs
[ "out" "bin" "dev" "static" "debug" ]

nix-repl> glibc_multi.outputs
[ "bin" "dev" "out" ]
```
