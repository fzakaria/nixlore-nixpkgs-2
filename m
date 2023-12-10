From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Sun, 10 Dec 2023 05:02:24 +0000
Message-ID: <257100.rc1421684826@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1352070580@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1352070580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1421684826
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -9,24 +9,31 @@
> [...]
> +      };
>  
>        forAllSystems = lib.genAttrs lib.systems.flakeExposed;
>      in
>      {
> +      overlays.default = final: prev: {
> +        lib = prev.lib.extend libVersionInfoOverlay;
> +      };

I think we should discourage `import inputs.nixpkgs`, because it just can't work well. It's just not something that can ever work as well as the actual flake outputs, unless flakes allows `outPath` to be a `__functor` function. I really don't know what to think of that... It should probably be an explicit feature of flakes and not something that allows arbitrary stuff to be put in `outPath`. And even then it's kind of bad because of `import "${inputs.nixpkgs}"`.

Ignoring all that ugliness for now, I think the `nixpkgs` should provide a proper `lib`-based entrypoint into Nixpkgs, just like we have `lib.nixosSystem`. That way it can actually work well, and not be a strange experience. (`import` a flake, really?)

Some possible names
- `lib.nixpkgs`: not a fan because Nixpkgs *should* be more than just the function that returns "pkgs"
- `lib.callNixpkgs`: arbitrary enough that we don't paint ourselves into a corner just yet

We should probably get the arguments right this time, along the lines of
`{ hostPlatform, buildPlatform ? hostPlatform, config , overlays }:` instead of the unholy mess that we have in `default.nix`. Maybe `default.nix` should stay bad, as a motivator for people to use the better entrypoint?

(As mentioned in the review, I think we should solve all these problems in a new PR after merging this one, and not have `overlays` in the outputs for this)
