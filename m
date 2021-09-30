From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Thu, 30 Sep 2021 10:04:23 +0000
Message-ID: <139948.rc719255561@nixpkgs.nixlore.dev>
In-Reply-To: <139948.patch.867000fbcee0@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.patch.867000fbcee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r719255561
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
> @@ -0,0 +1,334 @@
> [...]
> +            '';
> +          };
> +        };
> +
> +        config =
> +          let
> +            nick = mkDefault (builtins.replaceStrings [ "." ] [ "-" ] (
> +              config.networking.hostName + optionalString (config.networking.domain != null) ".${config.networking.domain}"

We have `config. networking.fqdn` if that suits you.
