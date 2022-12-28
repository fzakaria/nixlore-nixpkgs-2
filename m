From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Wed, 28 Dec 2022 18:32:23 +0000
Message-ID: <208020.c1366843709@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1366843709
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Can you explain why it's arbitrary?

iirc @edolstra's stance on the system for which to add attrs, is just the explicitly supported (by reason or by tests?) systems, to be determined by the flake author. This should therefore usually be a smaller set.
If we choose to list more than explicitly supported systems, many packages may even work on a larger set, provided that the flake instantiates their own nixpkgs via the function instead of `legacyPackages`.

> > I don't think combining the two into a single function is the right thing to do.
> 
> But that's literally what nixpkgs does

Other flakes aren't Nixpkgs and are supposed to consider for themselves what to support. By letting the flake author write their own `let` binding for this, they are set up for the future, where they likely will diverge from Nixpkgs' choice, if that's even a good first choice in the first place..


> I'll phrase it differently, for someone that comes newly to Nix and wants to write a flake, what logic do we recommend them to use for systems? And hopefully the answer is not a PhD thesis paper.

Assuming they don't use any framework like `flake-utils`, `flake-parts`, etc, and if I understand Eelco's design correctly, it should be

```nix
{
  # ...
  outputs = { nixpkgs, ... }:
  let inherit (nixpkgs) lib;
      supportedSystems = [ "x86_64-linux" ];
      forSystems = lib.genAttrs supportedSystems;
  in {
    # ...
  };
}
```

As for my own opinion, I agree that `supportedSystems` isn't something most flake authors should have to think about _at all_. The current flake design _requires_ authors to, but the solution is not to hide it away (and still require it) but to split the outputs along the proven roles of what used to be `default.nix` vs `release.nix`. This has been discussed extensively in the nix repo, but little action has been taken. I hope the nix team can make decide a direction, but as far as I'm aware, we don't have a lot of resources for feature development. We're still recovering from a period of rather haphazard development from before the team was formed (and I don't mean that in a judging way; I'm confident that all contributors and maintainers have done their best given their constraints).
I'll see what I can do in the team.
