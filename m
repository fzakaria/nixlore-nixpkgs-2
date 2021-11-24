From: "GOKOP" <GOKOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] translate-shell: added missing (runtime) dependency on hexdump
Date: Wed, 24 Nov 2021 13:00:27 +0000
Message-ID: <146322.c977855880@nixpkgs.nixlore.dev>
In-Reply-To: <146322@nixpkgs.nixlore.dev>
References: <146322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146322#issuecomment-977855880
X-GitHub-Login: GOKOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how it looks: (checked on same commit as you)
```
$ git rev-parse @
89b869ac0b2d8aa28f4971dc9bba755e29ad25ee

$ nix-build -A translate-shell
/nix/store/gcgpvva4kahyvc1zgs2vimnzqsqrnn4s-translate-shell-0.9.6.12

$ result/bin/trans -s en -t pl "hello world"     # works as long as it's able to find hexdump in my PATH
hello world

Witaj świecie

Tłumaczenia hello world
[ English -> Polski ]

hello world
    Witaj świecie, czeŚć Świecie, cześć świecie!

$ nix-shell -A translate-shell --pure # maybe it's a misconception of mine but shouldn't nix-shell environment contain all build and run time dependencies?

$ result/bin/trans -s en -t pl "hello world"
sh: 1: hexdump: not found
```

Also hexdump being mentioned in the actual script:
```
$ cat result/bin/trans 
#! /nix/store/l0wlqpbsvh1pgvhcdhw7qkka3d31si7k-bash-5.1-p8/bin/bash -e
export PATH='/nix/store/sqn31ly001033hsz0dpxwcsay5qdbk2w-gawk-5.1.1/bin:/nix/store/kraak5cql3zjqsb3jjv8d7i0qq30ikzs-curl-7.79.1-bin/bin:/nix/store/72vdginhi637lxyii5fnpmvf4jzc4gbk-ncurses-6.2/bin:/nix/store/m9kvns3b57adwynz6gl3i2w6m4cv3cm0-rlwrap-0.45.2/bin:/nix/store/p2m569gcvx0hr9x0my2002qa01sk351b-groff-1.22.4/bin:/nix/store/d1c3syzk39nkc1qzhlhjhs3s59w328ga-fribidi-1.0.10/bin'${PATH:+':'}$PATH
exec -a "$0" "/nix/store/gcgpvva4kahyvc1zgs2vimnzqsqrnn4s-translate-shell-0.9.6.12/bin/.trans-wrapped"  "$@"

$ grep hexdump /nix/store/gcgpvva4kahyvc1zgs2vimnzqsqrnn4s-translate-shell-0.9.6.12/bin/.trans-wrapped
command = "hexdump" " -v -e'1/1 \"%03u\" \" \"'"
command = "hexdump" " -v -e'1/1 \"%02X\" \" \"'"
```
