From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Wed, 30 Sep 2020 21:07:30 +0000
Message-ID: <99198.rc497801012@nixpkgs.nixlore.dev>
In-Reply-To: <99198.patch.cd1b59476793@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.patch.cd1b59476793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r497801012
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -15,9 +15,16 @@ let
> [...]
> +        # Terraform allow checking the provider versions, but this breaks
> +        # if the versions are not provided via file paths.
> +        mv go/bin/${repo}{,_v${version}}
> +
> +        # Place provider in Terraform 0.13 search location
> +        TF_13_PROVIDER_PATH=go/bin/${data.provider-source-address}/${version}/$(go env GOARCH)/
> +        mkdir -p $TF_13_PROVIDER_PATH
> +        ln -s go/bin/${repo}_v${version} $TF_13_PROVIDER_PATH

I went with the symlink approach to avoid making two copies of the binary, but it doesn't work.

I also question whether it's `toDrv` responsibility to make the binary available in the correct location as opposed to only building. I'm open to recommendations :upside_down_face:.
