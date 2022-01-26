From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Wed, 26 Jan 2022 14:12:57 +0000
Message-ID: <155851.c1022235087@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1022235087
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going off the rails a little bit on the `slashy-recover` branch, with the amount of Nix code...

I think I figured out the 2nd problem about rewriting dependencies.

I modified `lispWithPackages` so that slashy systems get "merged" into their parent system troughout the dependency tree.

As for an example of what I mean,

(`lisp-stat` depends on `data-frame`, which depends on `alexandria+`)

2. 
```
nix-repl> x = sbclWithPackages (ps: [ ps.lisp-stat ])
nix-repl> x.lispLibs                                                                                     
[ «derivation /nix/store/gnh7yj61rmc2lp5ski2qn0skr0fw6inx-lisp-stat-20211209-git.drv» ]

nix-repl> data-frame = builtins.elemAt (builtins.head x.lispLibs).lispLibs 2
«derivation /nix/store/715ckx2m569k9bcngs8xy7277kalncv9-data-frame-20211209-git.drv»

nix-repl> alexandria-plus = (builtins.elemAt data-frame.lispLibs 1) 
«derivation /nix/store/9bnghf94a0lazv25bjkdsmbi20jslkaw-alexandria+-20211230-git.drv»

nix-repl> alexandria-plus.systems 
[ "alexandria+" ]

nix-repl> alexandria-plus.lispLibs
[ «derivation /nix/store/wr6ij2dl3k82brbqa45kbbmr1s64vc2q-alexandria-20211209-git.drv» ]
```
3. 
```
nix-repl> y = sbclWithPackages (ps: [ ps.lisp-stat ps.alexandria_plus_slash_tests ])
nix-repl> y.lispLibs
[ «derivation /nix/store/yqn0lmifmnhxiq3hfb5xap9gvwxmd65m-lisp-stat-20211209-git.drv» «derivation /nix/store/0lqnchxj481lcyw6rh6zrwqf6gmzs3fa-alexandria+-20211230-git.drv» ]

nix-repl> data-frame = builtins.elemAt (builtins.head y.lispLibs).lispLibs 2
«derivation /nix/store/nv6d7cr5nh5mghnc0xxc99xy2vwxjmvx-data-frame-20211209-git.drv»

nix-repl> alexandria-plus = (builtins.elemAt data-frame.lispLibs 1) 
«derivation /nix/store/0lqnchxj481lcyw6rh6zrwqf6gmzs3fa-alexandria+-20211230-git.drv»
(Same as in y.lispLibs!)

nix-repl> alexandria-plus.systems
[ "alexandria+" "alexandria+/tests" ]

nix-repl> alexandria-plus.lispLibs
[ «derivation /nix/store/wr6ij2dl3k82brbqa45kbbmr1s64vc2q-alexandria-20211209-git.drv» «derivation /nix/store/jn9c9rzcxrgj7341931b1a3ylwh5wc29-parachute-20211020-git.drv» ]
```

Gonna try some more complex examples, and try to figure out a way to have a similiar thing for `sbclPackages` itself - maybe useful for ad-hoc dependencies on slashy systems.
