From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: repl fails to start
Date: Sat, 14 Nov 2020 18:27:47 +0000
Message-ID: <103557.c727247052@nixpkgs.nixlore.dev>
In-Reply-To: <103557@nixpkgs.nixlore.dev>
References: <103557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103557#issuecomment-727247052
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mcncm. Thanks for the report.

I just checked on my Ubuntu+nix and also on my NixOO 20.09 and it works fine for me:
```
$ nix-shell --pure -p '(import <nixos> {}).idris2' --run idris2
[...]
$ nix-shell --pure -p '(import <nixos-unstable> {}).idris2' --run idris2
     ____    __     _         ___                                           
    /  _/___/ /____(_)____   |__ \                                          
    / // __  / ___/ / ___/   __/ /     Version 0.2.1
  _/ // /_/ / /  / (__  )   / __/      https://www.idris-lang.org           
 /___/\__,_/_/  /_/____/   /____/      Type :? for help                     

Welcome to Idris 2.  Enjoy yourself!
Main> 
Bye for now!
```
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.18, NixOS, 20.09.1784.29e9c10750e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1784.29e9c10750e, nixos-hardware, nixos-unstable-21.03pre250162.34ad166a830"`
 - channels(user): `"nixos-unstable-21.03pre251971.a371c107116"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Can you try using the nixos channel as above and see if you can reproduce the problem?

It looks to me like a shared library cannot be found in your case. The function that can't be found in your case is in a shared library attached via the idris2 startup script. Can you do the following?
```
$ nix-shell -p idris2
[nix-shell:~]$ which -a idris2
/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/bin/idris2

[nix-shell:~]$ cat $(which -a idris2)
#! /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash -e
export CHEZ=${CHEZ-'/nix/store/kpbgiw94z1d26f1finarzkwxcgqr3qm5-chez-scheme-9.5.2/bin/scheme'}
export IDRIS2_LIBS=$IDRIS2_LIBS${IDRIS2_LIBS:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib'
export IDRIS2_DATA=$IDRIS2_DATA${IDRIS2_DATA:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/support'
export IDRIS2_PATH=$IDRIS2_PATH${IDRIS2_PATH:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/base:/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/contrib:/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/network:/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/prelude'
export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+':'}'/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib'
exec -a "$0" "/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/bin/.idris2-wrapped"  "$@"
```
And then for the path in `LD_LIBRARY_PATH` do:
```
[nix-shell:~]$ ls /nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib
libidris2_support.a  libidris2_support.so

[nix-shell:~]$ strings /nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1/idris2-0.2.1/lib/libidris2_support.so | grep idris2_readBufferData
idris2_readBufferData
```
Of course, the hashes in the paths might be slightly different for you.

This path should also be the same as:
```
[nix-shell:~]$ nix repl '<nixos>'
Welcome to Nix version 2.3.7. Type :? for help.

Loading '<nixos>'...
Added 12430 variables.

nix-repl> "${idris2}"       
"/nix/store/h53m0qp4f062mjshichwknngzjililjp-idris2-0.2.1"
```
