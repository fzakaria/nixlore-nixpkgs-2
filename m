From: "mcncm" <mcncm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: repl fails to start
Date: Sat, 14 Nov 2020 18:59:13 +0000
Message-ID: <103557.c727251002@nixpkgs.nixlore.dev>
In-Reply-To: <103557@nixpkgs.nixlore.dev>
References: <103557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103557#issuecomment-727251002
X-GitHub-Login: mcncm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wchresta, thanks for taking a look! Here are the outputs of my following your diagnostics literally:
```
[nix-shell:~]$ which -a idris2
/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/bin/idris2
/run/current-system/sw/bin/idris2

[nix-shell:~]$ cat $(which -a idris2)
#! /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash -e
export CHEZ=${CHEZ-'/nix/store/kpbgiw94z1d26f1finarzkwxcgqr3qm5-chez-scheme-9.5.2/bin/scheme'}
export IDRIS2_LIBS=$IDRIS2_LIBS${IDRIS2_LIBS:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib'
export IDRIS2_DATA=$IDRIS2_DATA${IDRIS2_DATA:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/support'
export IDRIS2_PATH=$IDRIS2_PATH${IDRIS2_PATH:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/base:/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/contrib:/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/network:/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/prelude'
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib'
exec -a "$0" "/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/bin/.idris2-wrapped"  "$@"
#! /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash -e
export CHEZ=${CHEZ-'/nix/store/kpbgiw94z1d26f1finarzkwxcgqr3qm5-chez-scheme-9.5.2/bin/scheme'}
export IDRIS2_LIBS=$IDRIS2_LIBS${IDRIS2_LIBS:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib'
export IDRIS2_DATA=$IDRIS2_DATA${IDRIS2_DATA:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/support'
export IDRIS2_PATH=$IDRIS2_PATH${IDRIS2_PATH:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/base:/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/contrib:/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/network:/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/prelude'
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib'
exec -a "$0" "/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/bin/.idris2-wrapped"  "$@"



[nix-shell:~]$ ls /nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib
libidris2_support.a  libidris2_support.so

[nix-shell:~]$ strings /nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib/libidris2_support.so | grep idris2_readBufferData
idris2_readBufferData
idris2_readBufferData


[nix-shell:~]$ nix repl '<nixos>'
Welcome to Nix version 2.3.7. Type :? for help.

Loading '<nixos>'...
Added 12439 variables.

nix-repl> "${idris2}"
"/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1"
```
It looks like our hashes are the same, but some of the outputs are not; _e.g._ there are _two_ instances of the string `idris2_readBufferData` in my `libidris2_support.so`, but only one in yours. That shouldn't be different, right?

The good news: It _does_ work when I use the `--pure` flag to `nix-shell`, exactly as you wrote it! This is true even on stable:
```
[nix-shell:~]$ nix-shell --pure -p '(import <nixos> {}).idris2' --run idris2
[...Idris 2 ascii art...]
Welcome to Idris 2.  Enjoy yourself!
Main> :q
Bye for now!

[nix-shell:~]$ nix-shell -p idris2 --run idris2
[...Idris 2 ascii art...]
Welcome to Idris 2.  Enjoy yourself!
Exception in foreign-procedure: no entry for "idris2_readBufferData"
```
I guess that means there's some conflict with something else in my environment? Some environment variable? I'm not really sure what it could be.
