From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Mon, 06 Feb 2023 14:43:57 +0000
Message-ID: <208020.c1419196629@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1419196629
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just my 2 nix'es:
> I believe that we should not encourage people to depend on nixpkgs and this should be resolved in `nix` itself.
>
> In the future, once flakes are stabilized and are feature complete I'd expect to see simple flakes look something like this: https://github.com/gytis-ivaskevicius/nix-patterns/tree/master/07-blueprints-no-nixpkgs
>
> This has several advantages:
> - You have an **option** to depend on developer-provided `nixpkgs` if you feel like it
> - Not to depend on nixpkgs and be sure of it (no nixpkgs input - no chances of shooting yourself in a foot with multiple nixpkgs imports. Otherwise, you don't know what the developer is doing, he might import nixpkgs for you which would mean secondary nixpkgs evaluation no matter if you overwrite nixpkgs or not)
> - Not to depend on developer-provided `<system>`'s
> - No longer a need to use `drv.override {}`
> - No more developers forgetting to use `pkgs.callPackage`
> - No more overlays - unless you feel like it ;)
>
>
>

This sounds like a problem that's covered by `overlays` outputs in flakes.

I understand the wart, and agree that forcing deep `follows` is annoying ( you basically have to use a modified `callFlake` ).

What I'm not really following is how avoiding a Nixpkgs input resolves these issues. Unless you completely avoided `stdenv` and bootstrap a set of flakes from `derivation`, you're still going to end up referring to it with something like `fetchurl`.

Maybe I'm misunderstanding your pitch though.
