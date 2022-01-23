From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/locate Add support for plocate
Date: Sun, 23 Jan 2022 20:35:01 +0000
Message-ID: <156185.rc790327884@nixpkgs.nixlore.dev>
In-Reply-To: <156185.patch.7af99c286c15@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev> <156185.patch.7af99c286c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185#discussion_r790327884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -5,11 +5,18 @@ with lib;
> [...]
> -    (mkRemovedOptionModule [ "services" "locate" "includeStore" ] "Use services.locate.prunePaths" )
> +    (mkRenamedOptionModule [ "services" "locate" "period" ] [
> +      "services"
> +      "locate"
> +      "interval"
> +    ])
> +    (mkRemovedOptionModule [ "services" "locate" "includeStore" ]
> +      "Use services.locate.prunePaths")

```suggestion
    (mkRenamedOptionModule [ "services" "locate" "period" ] [ "services" "locate" "interval" ])
    (mkRemovedOptionModule [ "services" "locate" "includeStore" ] "Use services.locate.prunePaths")
```
