From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Thu, 08 Oct 2020 17:53:06 +0000
Message-ID: <99198.rc501906110@nixpkgs.nixlore.dev>
In-Reply-To: <99198.rc500444255@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.rc500444255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r501906110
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

Fixed!
```tf
# main.tf
terraform {
  required_providers {
    acme = {
      source  = "getstackhead/acme"
      version = "1.5.0-patched"
    }
    auth0 = {
      source  = "nixpkgs/terraform-providers/auth0"
      version = "0.11.0"
    }
    cloudinit = {
      source  = "hashicorp/cloudinit"
      version = "1.0.0"
    }
    dns = {
      source  = "hashicorp/dns"
      version = "2.2.0"
    }
  }
}

provider "acme" {}
provider "auth0" {}
provider "cloudinit" {}
provider "dns" {}
```

```sh
nix-shell -I nixpkgs=$HOME/projects/nix/nixpkgs -p 'terraform_0_13.withPlugins (p : with p; [acme auth0 cloudinit dns])' --command "terraform init"

Initializing the backend...

Initializing provider plugins...
- Finding getstackhead/acme versions matching "1.5.0-patched"...
- Finding nixpkgs/terraform-providers/auth0 versions matching "0.11.0"...
- Finding hashicorp/cloudinit versions matching "1.0.0"...
- Finding hashicorp/dns versions matching "2.2.0"...
- Installing getstackhead/acme v1.5.0-patched...
- Installed getstackhead/acme v1.5.0-patched (unauthenticated)
- Installing nixpkgs/terraform-providers/auth0 v0.11.0...
- Installed nixpkgs/terraform-providers/auth0 v0.11.0 (unauthenticated)
- Installing hashicorp/cloudinit v1.0.0...
- Installed hashicorp/cloudinit v1.0.0 (unauthenticated)
- Installing hashicorp/dns v2.2.0...
- Installed hashicorp/dns v2.2.0 (unauthenticated)

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.
```

![image](https://user-images.githubusercontent.com/1334474/95495381-40fd8400-0997-11eb-9b6c-9ad4f77a68d1.png)
