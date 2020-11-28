From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: handle go modules
Date: Sat, 28 Nov 2020 23:14:12 +0000
Message-ID: <104667.rc532117628@nixpkgs.nixlore.dev>
In-Reply-To: <104667.rc529790828@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev> <104667.rc529790828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667#discussion_r532117628
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -47,31 +88,62 @@ prefetch_github() {
> [...]
> -    "provider-source-address": "$provider_source_address"
> -  }
> -}
> -EOF
> -
> -original_provider_list="$(mktemp)"
> -cat providers.json > "$original_provider_list"
> +if [[ $old_vendor_sha256 != "null" || "$vendor" = 1 ]]; then

fixed in 6449824f3754878de6be1a555ad5ec2d9509236f , let me know if that works for you
