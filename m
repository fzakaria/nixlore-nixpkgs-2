From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.base_0_12: Add dune_1 to build inputs for dune.configurator
Date: Thu, 03 Mar 2022 15:45:54 +0000
Message-ID: <162636.c1058176375@nixpkgs.nixlore.dev>
In-Reply-To: <162636@nixpkgs.nixlore.dev>
References: <162636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162636#issuecomment-1058176375
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I remember, the reason I added `useDune2 = true` there was because base started failing with this:
```
File "src/discover/dune", line 1, characters 41-58:
1 | (executables (names discover) (libraries dune.configurator)
                                             ^^^^^^^^^^^^^^^^^
Error: Library "dune.configurator" not found.
Hint: try: dune external-lib-deps --missing -p base -j 16 @@default
                          
error: builder for '/nix/store/gssfvk9hbms2l6fff2sv9y0721l0lwqc-ocaml4.07.1-base-0.12.2.drv' failed with exit code 1;
       last 10 log lines:
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > File "src/discover/dune", line 1, characters 41-58:
       > 1 | (executables (names discover) (libraries dune.configurator)
       >                                              ^^^^^^^^^^^^^^^^^
       > Error: Library "dune.configurator" not found.
       > Hint: try: dune external-lib-deps --missing -p base -j 16 @@default
       >
       For full logs, run 'nix log /nix/store/gssfvk9hbms2l6fff2sv9y0721l0lwqc-ocaml4.07.1-base-0.12.2.drv'.
 ```
