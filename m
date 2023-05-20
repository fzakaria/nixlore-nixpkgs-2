From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules.facts: use backup url
Date: Sat, 20 May 2023 10:07:23 +0000
Message-ID: <232203.c1555878957@nixpkgs.nixlore.dev>
In-Reply-To: <232203@nixpkgs.nixlore.dev>
References: <232203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232203#issuecomment-1555878957
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still causing problems on hydra: https://hydra.nixos.org/build/219752603#tabs-summary

I suspect, that that comes from the "propagated" fail at the bottom of that list. And I suspect, that the propagation comes because we are using the same hash. Even though we have changed the format of this hash here in this PR, they are effectively the same:

```
$ nix hash to-sri --type sha256 09z1vwzjm7hlb529jl3hcjnfd11gh128lmdg51im7ar4jv4746iw
sha256-PBpyyJYkq1NjKK9VikSAL4TmrGRwUJlEWRSeKj/f4Sc=
```

This PR should have reached its integration into `nixos-unstable` : https://nixpk.gs/pr-tracker.html?pr=232203 

And it can build locally:  `nix build nixpkgs#sbclPackages.facts`

Do any of you know how to proceed with this, or should we ask in the ZHF issue ?
