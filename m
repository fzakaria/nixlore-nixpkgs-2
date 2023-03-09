From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Thu, 09 Mar 2023 13:41:19 +0000
Message-ID: <219906.rc1131047286@nixpkgs.nixlore.dev>
In-Reply-To: <219906.rc1130330588@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev> <219906.rc1130330588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#discussion_r1131047286
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/server.nix b/nixos/modules/services/continuous-integration/woodpecker/server.nix
> @@ -0,0 +1,104 @@
> [...]
> +            }
> +          '';
> +        description = lib.mdDoc "woodpecker-server config envrionment variables, for other options read the [documentation](https://woodpecker-ci.org/docs/administration/server-config)";
> +      };
> +      environmentFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;
> +        default = null;
> +        example = "/root/woodpecker-server.env";

I tested it, and it works. It seems like when starting the service it reads in the env vars before switching and starting the user. Yes the .env file was owned by the root user and group and only readable by them.
