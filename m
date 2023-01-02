From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta(hasUnsupportedPlatform): use lib.meta.availableOn
Date: Mon, 02 Jan 2023 04:37:32 +0000
Message-ID: <195294.rc1059832120@nixpkgs.nixlore.dev>
In-Reply-To: <195294.rc1000035799@nixpkgs.nixlore.dev>
References: <195294@nixpkgs.nixlore.dev> <195294.rc1000035799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195294#discussion_r1059832120
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -92,12 +92,15 @@ rec {
> [...]
>  
>         2. None of `meta.badPlatforms` pattern matches the given platform.
>    */
>    availableOn = platform: pkg:
> -    lib.any (platformMatch platform) pkg.meta.platforms &&
> +    if !(pkg?meta) then true else
> +    (!(pkg.meta ? platforms) ||
> +      lib.any (platformMatch platform) pkg.meta.platforms) &&

I think this altered the logic -- after the commit above `meta.badPlatforms` is ignored if `meta.platforms` is absent.  I have adjusted for this in 194a4ea1a236.
