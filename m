From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Tue, 06 Oct 2020 21:37:21 +0000
Message-ID: <99198.rc500610757@nixpkgs.nixlore.dev>
In-Reply-To: <99198.rc500444255@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.rc500444255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r500610757
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -2,11 +2,16 @@
> [...]
>  let
> -  list = import ./data.nix;
> +  list = lib.importJSON ./providers.json;
>  
> -  toDrv = data:
> +  toDrv = name: data:
> +    let
> +      fallbackProviderSourceAddress = "nixpkgs/${data.owner}/${name}";

This issue had nothing to do with the provider source address but with Terraform not following symlinks. According to the output  `only the base directory <plugin-dir> may be a symlink`, rules... are meant to be broken! (Terraform [source](https://github.com/hashicorp/terraform/blob/v0.13.4/internal/getproviders/filesystem_search.go#L68-L74))
```
Initializing provider plugins...
- Finding hashicorp/cloudinit versions matching "1.0.0"...
2020/10/06 22:35:06 [WARN] Provider plugin search ignored symlink /nix/store/ws0i4lifcj0sk4x5zhxbqkyj29b5yyvp-tf-plugin-env/bin/terraform-provider-cloudinit_v1.0.0: only the base directory /nix/store/ws0i4lifcj0sk4x5zhxbqkyj29b5yyvp-tf-plugin-env/bin may be a symlink
2020/10/06 22:35:06 [WARN] Provider plugin search ignored symlink /nix/store/ws0i4lifcj0sk4x5zhxbqkyj29b5yyvp-tf-plugin-env/bin/terraform-provider-dns_v2.2.0: only the base directory /nix/store/ws0i4lifcj0sk4x5zhxbqkyj29b5yyvp-tf-plugin-env/bin may be a symlink
- Finding latest version of hashicorp/dns...

Error: Failed to query available provider packages

Could not retrieve the list of available versions for provider
hashicorp/cloudinit: provider registry.terraform.io/hashicorp/cloudinit was
not found in any of the search locations

- /nix/store/ws0i4lifcj0sk4x5zhxbqkyj29b5yyvp-tf-plugin-env/bin


Error: Failed to query available provider packages

Could not retrieve the list of available versions for provider hashicorp/dns:
provider registry.terraform.io/hashicorp/dns was not found in any of the
search locations

- /nix/store/ws0i4lifcj0sk4x5zhxbqkyj29b5yyvp-tf-plugin-env/bin
```
EDIT: issue only manifest itself with more than one plugin (e.g. `terraform_0_13.withPlugins (p : [p.acme p.auth0])` as nix will create the symlink structure shown in the previous comment.
