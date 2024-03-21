From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/adapters.nix: Fix for overlay style arguments
Date: Thu, 21 Mar 2024 08:40:53 +0000
Message-ID: <176385.c2011645925@nixpkgs.nixlore.dev>
In-Reply-To: <176385@nixpkgs.nixlore.dev>
References: <176385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176385#issuecomment-2011645925
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` says it caused a regression of https://github.com/NixOS/nixpkgs/issues/277285 where `pkgsStatic.php` falls into infinite recursion:

```
$ nix build --no-link -f. pkgsStatic.php
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/slyfox/dev/git/nixpkgs-master/lib/customisation.nix:205:13:
          204|     in if missingArgs == {}
          205|        then makeOverridable f allArgs
             |             ^
          206|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /home/slyfox/dev/git/nixpkgs-master/lib/customisation.nix:108:7:
          107|     in
          108|       if isAttrs result then
             |       ^
          109|         result // {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: stack overflow; max-call-depth exceeded
       at /home/slyfox/dev/git/nixpkgs-master/pkgs/development/interpreters/php/generic.nix:71:22:
           70|         let
           71|           fApplied = f attrs;
             |                      ^
           72|           attrs' = attrs // fApplied;
```
