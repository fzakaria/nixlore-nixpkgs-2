From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scorecard: 2.2.8 -> 3.0.1
Date: Sun, 10 Oct 2021 16:22:30 +0000
Message-ID: <140968.rc725663411@nixpkgs.nixlore.dev>
In-Reply-To: <140968.rc724950176@nixpkgs.nixlore.dev>
References: <140968@nixpkgs.nixlore.dev> <140968.rc724950176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140968#discussion_r725663411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/scorecard/default.nix b/pkgs/tools/security/scorecard/default.nix
> @@ -20,10 +22,17 @@ buildGoModule rec {
> [...]
> -    "-X github.com/ossf/scorecard/v2/pkg.gitTreeState=clean"
> +    "-X github.com/ossf/scorecard/v${lib.versions.major version}/pkg.gitVersion=v${version}"
> +    "-X github.com/ossf/scorecard/v${lib.versions.major version}/pkg.gitTreeState=clean"
>    ];
>  
> +  # Access SOURCE_DATE_EPOCH variable within bash
> +  preBuild = ''
> +    if [ -n "$SOURCE_DATE_EPOCH" ]; then

> If something breaks and it doesn't get set, if someone unsets it on purpose.

Nothing should unset that on purpose. If this env is not set something is very wrong with your setup.

> The cost of checking is going to be a less than a millisecond

That is not the point. We have a sandbox for a good reason.

Also I personally really don't like this kind of programming because silently ignoring errors is just a bad idea.
