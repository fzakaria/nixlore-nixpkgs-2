From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: handle go modules
Date: Tue, 01 Dec 2020 10:01:23 +0000
Message-ID: <104667.rc533259798@nixpkgs.nixlore.dev>
In-Reply-To: <104667.rc533235073@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev> <104667.rc533235073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667#discussion_r533259798
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -1,42 +1,94 @@
> [...]
> 
> -if [ "$provider_source_address" == "null" ]; then
> -  echo "No provider source address specified with provider: $provider_name"
> -  exit 1
> -fi
> +# Usage: read_attr <key>
> +read_attr() {
> +  jq -r ".$provider_name.\"$1\"" providers.json

Good idea, thanks
