From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-full: fix evaluation
Date: Fri, 09 Oct 2020 12:18:49 +0000
Message-ID: <100072.rc502387367@nixpkgs.nixlore.dev>
In-Reply-To: <100072.patch.c79ff8ddca6a@nixpkgs.nixlore.dev>
References: <100072@nixpkgs.nixlore.dev> <100072.patch.c79ff8ddca6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100072#discussion_r502387367
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -62,21 +62,27 @@ let
> [...]
> +            inherit (pl) version GOOS GOARCH;
> +
> +            pname = pl.pname or (throw "${pl.name} is missing a pname attribute");
> +
> +            # This is just the name, without the terraform-provider- prefix
> +            plugin_name = lib.removePrefix "terraform-provider-" pname;
> +
> +            slug = pl.passthru.provider-source-address or "nixpkgs/${plugin_name}";

Host is missing the provider source address.
```suggestion
            slug = pl.passthru.provider-source-address or "registry.terraform.io/nixpkgs/${plugin_name}";
```
