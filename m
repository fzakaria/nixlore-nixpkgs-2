From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Thu, 08 Oct 2020 21:03:01 +0000
Message-ID: <99198.rc502010774@nixpkgs.nixlore.dev>
In-Reply-To: <99198.patch.cd1b59476793@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.patch.cd1b59476793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r502010774
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -2,11 +2,16 @@
> [...]
> -  list = import ./data.nix;
> +  list = lib.importJSON ./providers.json;
>  
> -  toDrv = data:
> +  toDrv = name: data:
> +    let
> +      fallbackProviderSourceAddress = "nixpkgs/${data.owner}/${name}";
> +      providerSourceAddress = lib.attrByPath ["provider-source-address"] fallbackProviderSourceAddress data;

this is a little bit cleaner, the `or` operator is triggered if the key doesn't exist.
```suggestion
      providerSourceAddress = data.provider-source-address or fallbackProviderSourceAddress;
```
