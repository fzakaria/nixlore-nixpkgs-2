From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] terraform-providers: build automated providers with Go module
Date: Fri, 20 Nov 2020 07:46:58 +0000
Message-ID: <103822.rc527496084@nixpkgs.nixlore.dev>
In-Reply-To: <103822.rc527067097@nixpkgs.nixlore.dev>
References: <103822@nixpkgs.nixlore.dev> <103822.rc527067097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103822#discussion_r527496084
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

Indeed, the function is the least ambiguous of the two. Fixed it now.
