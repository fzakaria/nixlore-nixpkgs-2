From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta(hasUnsupportedPlatform): use lib.meta.availableOn
Date: Thu, 20 Oct 2022 00:22:30 +0000
Message-ID: <195294.rc1000035799@nixpkgs.nixlore.dev>
In-Reply-To: <195294.patch.789be4d91289@nixpkgs.nixlore.dev>
References: <195294@nixpkgs.nixlore.dev> <195294.patch.789be4d91289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195294#discussion_r1000035799
X-GitHub-Login: sternenseemann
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

You can check the full attribute path using `?`.

```suggestion
    if !(pkg ? meta.platforms) then true else
    lib.any (platformMatch platform) pkg.meta.platforms &&
```
