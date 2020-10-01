From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Thu, 01 Oct 2020 13:04:17 +0000
Message-ID: <99198.rc498227307@nixpkgs.nixlore.dev>
In-Reply-To: <99198.rc497801012@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.rc497801012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r498227307
X-GitHub-Login: zimbatm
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

A wrapper script that execs the providers should be a good alternative. It's the approach we are taking in https://github.com/numtide/generate-terraform-provider-shim to download providers on demand and it works fine there.
