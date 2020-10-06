From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Tue, 06 Oct 2020 16:42:28 +0000
Message-ID: <99198.rc500444255@nixpkgs.nixlore.dev>
In-Reply-To: <99198.patch.cd1b59476793@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.patch.cd1b59476793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r500444255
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

Provide a fallback for providers which haven't been updated to use the Terraform registry. But I haven't able to make this work.
```tf
# main.tf
terraform {
  required_providers {
    # ported to registry in this PR
    acme = {
      source = "getstackhead/acme"
      version = "1.5.0-patched"
    }
    # not ported to registry
    auth0 = {
      source = "nixpkgs/terraform-providers/auth0"
      version = "0.11.0"
    }
  }
}

provider "acme" {
}

provider "auth0" {
}
```

```bash
nix-shell -I nixpkgs=$PAHT_TO_NIXPKGS -p 'terraform_0_13.withPlugins (p : [p.acme p.auth0])' --command "terraform init"

Initializing the backend...

Initializing provider plugins...
- Using previously-installed getstackhead/acme v1.5.0-patched
- Finding nixpkgs/terraform-providers/auth0 versions matching "0.11.0"...

Error: Failed to query available provider packages

Could not retrieve the list of available versions for provider
nixpkgs/terraform-providers/auth0: provider nixpkgs/terraform-providers/auth0
was not found in any of the search locations

- /nix/store/04xgzlpfc1slds41idrh5j81l8h85mpg-tf-plugin-env/bin

```

And yet all seems in the correct location
```
tree -l /nix/store/04xgzlpfc1slds41idrh5j81l8h85mpg-tf-plugin-env/bin
/nix/store/04xgzlpfc1slds41idrh5j81l8h85mpg-tf-plugin-env/bin
├── nixpkgs -> /nix/store/y16ks7jgads2y8gjzv6y7dv5sd6ydnln-terraform-provider-auth0-0.11.0/bin/nixpkgs
│   └── terraform-providers
│       └── auth0
│           └── 0.11.0
│               └── linux_amd64
│                   └── terraform-provider-auth0_v0.11.0
├── registry.terraform.io -> /nix/store/fay4phh1p79wbl4ywzf9zcvs5hcs4sf4-terraform-provider-acme-1.5.0-patched/bin/registry.terraform.io
│   └── getstackhead
│       └── acme
│           └── 1.5.0-patched
│               └── linux_amd64
│                   └── terraform-provider-acme_v1.5.0-patched
```
