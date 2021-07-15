From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2 REPL is broken
Date: Thu, 15 Jul 2021 22:07:41 +0000
Message-ID: <130310.c881042635@nixpkgs.nixlore.dev>
In-Reply-To: <130310@nixpkgs.nixlore.dev>
References: <130310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130310#issuecomment-881042635
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ bash -x /etc/profiles/per-user/zseri/bin/idris2
+ export CHEZ=/nix/store/69ys5ichqp70bscm9a5nc7p3vs373f0m-chez-scheme-9.5.4/bin/scheme
+ CHEZ=/nix/store/69ys5ichqp70bscm9a5nc7p3vs373f0m-chez-scheme-9.5.4/bin/scheme
+ export IDRIS2_LIBS=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/lib
+ IDRIS2_LIBS=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/lib
+ export IDRIS2_DATA=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/support
+ IDRIS2_DATA=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/support
+ export IDRIS2_PATH=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/base:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/contrib:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/network:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/prelude
+ IDRIS2_PATH=/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/base:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/contrib:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/network:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/prelude
+ export LD_LIBRARY_PATH=/nix/store/zxhbjpb1x6xk4kiich46q21hfad54ffp-sane-config/lib/sane:/run/current-system/sw/lib/pipewire:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/lib
+ LD_LIBRARY_PATH=/nix/store/zxhbjpb1x6xk4kiich46q21hfad54ffp-sane-config/lib/sane:/run/current-system/sw/lib/pipewire:/nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0/lib
+ exec -a /etc/profiles/per-user/zseri/bin/idris2 /nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/bin/.idris2-wrapped
     ____    __     _         ___                                           
    /  _/___/ /____(_)____   |__ \                                          
    / // __  / ___/ / ___/   __/ /     Version 0.4.0
  _/ // /_/ / /  / (__  )   / __/      https://www.idris-lang.org           
 /___/\__,_/_/  /_/____/   /____/      Type :? for help                     

Welcome to Idris 2.  Enjoy yourself!
Uncaught error: Error: Module Prelude not found

(Interactive):1:1--1:1
 1 | 
```

```
$ ls -las /nix/store/lbpcl5lkpk881i3rmpqpz9a4h28a0zlv-idris2-0.4.0/idris2-0.4.0
total 0
0 dr-xr-xr-x 1 root root 160  1. Jan 1970  .
0 dr-xr-xr-x 1 root root  36  1. Jan 1970  ..
0 dr-xr-xr-x 1 root root  98  1. Jan 1970  base-0.4.0
0 dr-xr-xr-x 1 root root 110  1. Jan 1970  contrib-0.4.0
0 dr-xr-xr-x 1 root root 180  1. Jan 1970  include
0 dr-xr-xr-x 1 root root  78  1. Jan 1970  lib
0 dr-xr-xr-x 1 root root  28  1. Jan 1970  network-0.4.0
0 dr-xr-xr-x 1 root root  78  1. Jan 1970  prelude-0.4.0
0 dr-xr-xr-x 1 root root 266  1. Jan 1970  refc
0 dr-xr-xr-x 1 root root  44  1. Jan 1970  support
0 dr-xr-xr-x 1 root root   8  1. Jan 1970  test-0.4.0
```

The library paths mismatch.
