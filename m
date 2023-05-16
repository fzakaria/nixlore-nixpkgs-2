From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk: bootstrap headless variant with headless openjdk
Date: Tue, 16 May 2023 16:06:34 +0000
Message-ID: <213812.c1549961656@nixpkgs.nixlore.dev>
In-Reply-To: <213812@nixpkgs.nixlore.dev>
References: <213812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213812#issuecomment-1549961656
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks evaluation in nix-index-database... https://github.com/Mic92/nix-index-database/issues/56
Where is gtkSupport defined?

```
error: anonymous function at /home/joerg/git/nixpkgs/pkgs/development/compilers/openjdk/bootstrap.nix:1:1 called with unexpected argument 'gtkSupport'

       at /home/joerg/git/nixpkgs/lib/customisation.nix:80:16:

           79|     let
           80|       result = f origArgs;
             |                ^
           81|
(use '--show-trace' to show detailed location information)

noglob nix shell --inputs-from .# nixpkgs#nix-index -c nix-index --db    2>&1  12.91s user 2.64s system 73% cpu 21.142 total
```
