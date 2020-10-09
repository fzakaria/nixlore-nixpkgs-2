From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-full: fix evaluation
Date: Fri, 09 Oct 2020 11:59:32 +0000
Message-ID: <100072.rc502378048@nixpkgs.nixlore.dev>
In-Reply-To: <100072.rc502354924@nixpkgs.nixlore.dev>
References: <100072@nixpkgs.nixlore.dev> <100072.rc502354924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100072#discussion_r502378048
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

It would when the provided is placed inside the `registry.terraform.io` host directory.

```nix
"registry.terraform.io/nixpkgs/${lib.replaceStrings ["terraform-provider-"] [""] pname}"
```

When the host section of provider source address is omitted, it defaults to `registry.terraform.io`.
