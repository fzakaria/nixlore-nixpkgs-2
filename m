From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] terraform-providers: build automated providers with Go module
Date: Thu, 19 Nov 2020 17:52:06 +0000
Message-ID: <103822.rc527083900@nixpkgs.nixlore.dev>
In-Reply-To: <103822.rc527067097@nixpkgs.nixlore.dev>
References: <103822@nixpkgs.nixlore.dev> <103822.rc527067097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103822#discussion_r527083900
X-GitHub-Login: timstott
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

This is some legit nix ([source](https://nixos.org/manual/nix/stable/#sec-language-operators)) :wink: 

![image](https://user-images.githubusercontent.com/1334474/99703219-bf693d80-2a8e-11eb-8929-7873ec510411.png)

More than happy to use the `lib.hasAttr` function instead of the `?` operator if that is the preferred way.
