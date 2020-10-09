From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-full: fix evaluation
Date: Fri, 09 Oct 2020 11:43:59 +0000
Message-ID: <100072.rc502370637@nixpkgs.nixlore.dev>
In-Reply-To: <100072.rc502354924@nixpkgs.nixlore.dev>
References: <100072@nixpkgs.nixlore.dev> <100072.rc502354924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100072#discussion_r502370637
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -62,21 +62,24 @@ let
> [...]
>            pluginDir = lib.concatMapStrings (pl: let
> -            inherit (pl) repo version GOOS GOARCH;
> -            inherit (pl.passthru) providerSourceAddress;
> +            inherit (pl) version GOOS GOARCH;
> +
> +            pname = pl.pname or (throw "${pl.name} is missing a pname attribute");
> +
> +            slug = pl.passthru.providerSourceAddress or "nixpkgs/${pname}";

`"nixpkgs/${pname}"` lacks the provider name in the path.

Example with `pname = "terraform-provider-auth0"`. The provider source address becomes `nixpkgs/terraform-provider-auth0` where it should be ideally be `nixpkgs/terraform-provider/auth0`.

`"nixpkgs/${pname}/${pname}"` most definitely doesn't work:
```
Error: Invalid provider type

  on main.tf line 7, in terraform:
   7:     auth0 = {
   8:       source  = "nixpkgs/terraform-provider-auth0/terraform-provider-auth0"
   9:       version = "0.11.0"
  10:     }

Provider source "nixpkgs/terraform-provider-auth0/terraform-provider-auth0"
has a type with the prefix "terraform-provider-", which isn't valid. Although
that prefix is often used in the names of version control repositories for
Terraform providers, provider source strings should not include it.

Did you mean "nixpkgs/terraform-provider-auth0/auth0"?
```
What about we strip `terraform-provider-` for the last segment of the path?


`"nixpkgs/${pname}/${lib.replaceStrings ["terraform-provider-"] [""] pname}"`
