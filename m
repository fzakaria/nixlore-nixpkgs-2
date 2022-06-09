From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trickster: 0.1.10 -> 1.1.5
Date: Thu, 09 Jun 2022 19:50:55 +0000
Message-ID: <177081.rc893898472@nixpkgs.nixlore.dev>
In-Reply-To: <177081.patch.82497b0e9f6b@nixpkgs.nixlore.dev>
References: <177081@nixpkgs.nixlore.dev> <177081.patch.82497b0e9f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177081#discussion_r893898472
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trickster.nix b/nixos/modules/services/networking/trickster.nix
> @@ -58,11 +61,19 @@ in
>          '';
>        };
>  
> -      origin = mkOption {
> +      origin-type = mkOption {
> +        type = types.str;
> +        default = "prometheus";

Not sure how to implement this correctly, but something along the lines of
```nix
types.oneOf [ "prometheus" "influxdb" ]
```
would be better IMO.
