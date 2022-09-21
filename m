From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: switch to hash/vendorHash
Date: Wed, 21 Sep 2022 11:22:58 +0000
Message-ID: <192193.rc976384746@nixpkgs.nixlore.dev>
In-Reply-To: <192193.patch.803c2617ef15@nixpkgs.nixlore.dev>
References: <192193@nixpkgs.nixlore.dev> <192193.patch.803c2617ef15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192193#discussion_r976384746
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/update-provider b/pkgs/applications/networking/cluster/terraform-providers/update-provider
> @@ -93,14 +93,14 @@ repo_root=$(git rev-parse --show-toplevel)
>  
>  generate_hash() {
>    nix-prefetch -I nixpkgs="${repo_root}" \
> -    "{ sha256 }: (import ${repo_root} {}).terraform-providers.${provider}.$1.overrideAttrs (_: { $2 = sha256; })"
> +    "{ sha256 }: (import ${repo_root} {}).terraform-providers.${provider}.$1.overrideAttrs (_: { inherit sha256; })"

Shouldn't that be `sha256`?
```suggestion
    "{ hash }: (import ${repo_root} {}).terraform-providers.${provider}.$1.overrideAttrs (_: { inherit hash; })"
```
