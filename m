From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: fix crossSystem localSystem comparison
Date: Sat, 17 Jun 2023 21:39:12 +0000
Message-ID: <237427.rc1233136921@nixpkgs.nixlore.dev>
In-Reply-To: <237427.rc1233111357@nixpkgs.nixlore.dev>
References: <237427@nixpkgs.nixlore.dev> <237427.rc1233111357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237427#discussion_r1233136921
X-GitHub-Login: ghost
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

> crossSystem0 and args.localSystem haven't been elaborated so they're possibly just strings

IMHO we should elaborate unconditionally here.
