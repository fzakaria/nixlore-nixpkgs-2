From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: make non-source consistent with documentation
Date: Sun, 03 Jul 2022 18:36:45 +0000
Message-ID: <175495.c1173150633@nixpkgs.nixlore.dev>
In-Reply-To: <175495@nixpkgs.nixlore.dev>
References: <175495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175495#issuecomment-1173150633
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using [these instructions](https://github.com/nixos/ofborg#running-meta-checks-locally):

```
$ curl -o outpaths.nix https://raw.githubusercontent.com/NixOS/ofborg/released/ofborg/src/outpaths.nix
$ GC_INITIAL_HEAP_SIZE=4g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > out-paths
error: value is a set while a list was expected

       at /git/nixpkgs/pkgs/stdenv/generic/check-meta.nix:93:30:

           92|
           93|   isNonSource = sourceTypes: lib.lists.any (t: !t.isSource) sourceTypes;
             |                              ^
           94|
(use '--show-trace' to show detailed location information)
```
