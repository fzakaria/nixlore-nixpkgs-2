From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgccjit: use current gcc version
Date: Fri, 26 Feb 2021 04:17:25 +0000
Message-ID: <111166.c786400156@nixpkgs.nixlore.dev>
In-Reply-To: <111166@nixpkgs.nixlore.dev>
References: <111166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111166#issuecomment-786400156
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of this change, I'm seeing compilation failures building `libgccjit` 10 on Darwin:
```
/nix/store/5y6lcfjghk5kbv4782vi7w79vz60gsyn-bash-4.4-p23/bin/bash ../../gcc-10.2.0/gcc/../install-sh -c -s libgccjit.so.0.0.1 \
  //nix/store/80kgw8spyllzacqbwmr20r9mw7y8xq53-libgccjit-10.2.0/lib/libgccjit.so.0.0.1
strip: error: symbols referenced by indirect symbol table entries that can't be stripped in: /nix/store/80kgw8spyllzacqbwmr20r9mw7y8xq53-libgccjit-10.2.0/lib/_inst.6848_
__NSGetEnviron
__Unwind_Backtrac
```
which looks like what @antifuchs encountered [here](https://github.com/NixOS/nixpkgs/pull/93716#issuecomment-667455866). Any idea what the solution is?
