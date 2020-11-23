From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: handle go modules
Date: Mon, 23 Nov 2020 13:48:31 +0000
Message-ID: <104667.rc528714854@nixpkgs.nixlore.dev>
In-Reply-To: <104667.rc528693669@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev> <104667.rc528693669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667#discussion_r528714854
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -47,31 +96,41 @@ prefetch_github() {
>    nix-prefetch-url --unpack "https://github.com/$owner/$repo/archive/$rev.tar.gz"
>  }
> 
> +version="$(jq -r '.version' <<< "$registry_response")"
> +if [[ "$old_version" = "$version" && "$force" != 1 ]]; then
> +  echo "$provider_name is already at version $version"
> +  exit

It's not an error if the provider is already up to date
