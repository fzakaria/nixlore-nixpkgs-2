From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: handle go modules
Date: Tue, 01 Dec 2020 09:33:42 +0000
Message-ID: <104667.rc533224453@nixpkgs.nixlore.dev>
In-Reply-To: <104667.rc529790828@nixpkgs.nixlore.dev>
References: <104667@nixpkgs.nixlore.dev> <104667.rc529790828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104667#discussion_r533224453
X-GitHub-Login: timstott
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

Fantastic :1st_place_medal:
