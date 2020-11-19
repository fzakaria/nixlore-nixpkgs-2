From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] terraform-providers: build automated providers with Go module
Date: Thu, 19 Nov 2020 17:26:40 +0000
Message-ID: <103822.rc527067097@nixpkgs.nixlore.dev>
In-Reply-To: <103822.patch.61ebe1f9f603@nixpkgs.nixlore.dev>
References: <103822@nixpkgs.nixlore.dev> <103822.patch.61ebe1f9f603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103822#discussion_r527067097
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -22,133 +39,20 @@ let
> [...]
> -      doCheck = false;
> -    });
> -
>    # These providers are managed with the ./update-all script
> -  automated-providers = lib.mapAttrs (toDrv) list;
> +  automated-providers = lib.mapAttrs (name: attrs:
> +    (if attrs ? vendorSha256 then buildWithGoModule else buildWithGoPackage)
> +      name attrs) list;

I don't think this is right. shouldn't it be:
```suggestion
    (if (lib.hasAttr "vendorSha256" attrs) then buildWithGoModule else buildWithGoPackage)
      name attrs) list;
```
