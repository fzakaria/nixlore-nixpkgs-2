From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: fix crossSystem localSystem comparison
Date: Sat, 17 Jun 2023 19:06:45 +0000
Message-ID: <237427.rc1233111357@nixpkgs.nixlore.dev>
In-Reply-To: <237427.patch.87c34c6f266c@nixpkgs.nixlore.dev>
References: <237427@nixpkgs.nixlore.dev> <237427.patch.87c34c6f266c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237427#discussion_r1233111357
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -60,11 +60,24 @@ in let
> [...]
> +  # Condition preserves sharing which in turn improves equality within this Nixpkgs.
> +  #
> +  # Use `lib.systems.equals` to compare systems.
>    crossSystem =
> -    if crossSystem0 == null || crossSystem0 == args.localSystem
> -    then localSystem
> -    else lib.systems.elaborate crossSystem0;
> +    if crossSystem0 == null || lib.systems.equals crossSystem0 args.localSystem

https://gist.github.com/GrahamcOfBorg/1e800ef80702f76206b24b79c9f0dc1d

`error: value is a string while a set was expected`

crossSystem0 and args.localSystem haven't been elaborated so they're possibly just strings
