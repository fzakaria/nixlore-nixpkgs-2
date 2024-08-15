From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Thu, 15 Aug 2024 22:20:35 +0000
Message-ID: <208242.c2292375989@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2292375989
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion, complex submodule types are exactly a case where `with` is tempting but harmful due to the lack of scope checking and potential name confusion. `meta` is whatever by comparison.

It's only an issue with submodules if you don't "split" them, right? i guess that's not a requirement, but it's a very common pattern afaict, i.e.
```nix
let
  inherit (lib) mkOption types;

  somethingModule = {};
  otherModule = {};
in
{
  options.parent = mkOption {
    # dunno if you even _can_ use `either` with submodules, but this is just an example to show the pattern :) just see, idunno, the nginx module.
    type = with types; either (submodule somethingModule) (submodule otherModule);
  };
}
```
---

> I don’t prefer to use them myself, but I think it’d be pointlessly antisocial to nitpick others doing so.

I agree. Honestly, I just don't want to lose `with types;` (for cases where scoping is a non-issue) and `with lib.{maintainers,license};`. That's essentially the only place I see `with` being useful anyway (other than actual nixosConfigurations where e.g. making package lists is a very normal ask1, but even then it can sometimes come back to bite you...).

1. I wouldn't really consider `lib.attrValues { inherit (pkgs) ... ;}` a nice nor beginner-friendly pattern (and it seems this whole `with` debate mostly concerns not overcomplicating it for newcomers)
