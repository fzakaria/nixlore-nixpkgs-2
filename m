From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scorecard: 2.2.8 -> 3.0.1
Date: Sun, 10 Oct 2021 15:30:51 +0000
Message-ID: <140968.rc725656607@nixpkgs.nixlore.dev>
In-Reply-To: <140968.rc724950176@nixpkgs.nixlore.dev>
References: <140968@nixpkgs.nixlore.dev> <140968.rc724950176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140968#discussion_r725656607
X-GitHub-Login: 06kellyjac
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

Set the correct SOURCE_DATE_EPOCH via the postFetch similar to chroma
