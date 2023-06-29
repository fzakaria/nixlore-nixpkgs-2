From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonManylinuxPackages: add libz and expat
Date: Thu, 29 Jun 2023 16:48:44 +0000
Message-ID: <196802.r1505720528@nixpkgs.nixlore.dev>
In-Reply-To: <196802@nixpkgs.nixlore.dev>
References: <196802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196802#pullrequestreview-1505720528
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the diff looks fine but the build throws errors:
```
nix-build -A pythonManylinuxPackages                            
error:
       … while calling the 'foldl'' builtin

         at /home/janik/Projects/nixos/nixpkgs/pkgs/development/interpreters/python/manylinux/default.nix:78:16:

           77|   # Additionally, add `autoPatchelfHook` to `nativeBuildInputs`.
           78|   manylinux1 = lib.unique (lib.attrValues manylinux1Libs);
             |                ^
           79|   manylinux2010 = lib.unique (lib.attrValues manylinux2010Libs);

       … while evaluating a branch condition

         at /home/janik/Projects/nixos/nixpkgs/lib/lists.nix:646:28:

          645|    */
          646|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
             |                            ^
          647|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: undefined variable 'libz'

       at /home/janik/Projects/nixos/nixpkgs/pkgs/development/interpreters/python/manylinux/default.nix:59:19:

           58|     "libglib-2.0.so.0" = glib;
           59|     "libz.so.1" = libz;
             |                   ^
           60|     "libexpat.so.1" = expat;
``` :/
