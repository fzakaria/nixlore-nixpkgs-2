From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BaGet package and service
Date: Sat, 08 Jan 2022 17:14:41 +0000
Message-ID: <154013.rc780687349@nixpkgs.nixlore.dev>
In-Reply-To: <154013.rc780685871@nixpkgs.nixlore.dev>
References: <154013@nixpkgs.nixlore.dev> <154013.rc780685871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154013#discussion_r780687349
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baget.nix b/nixos/modules/services/web-apps/baget.nix
> @@ -0,0 +1,104 @@
> [...]
> +        };
> +      };
> +    };
> +  };
> +
> +  configAttrs = recursiveUpdate defaultConfig cfg.extraConfig // { "ApiKey" = "REPLACE_WITH_API_KEY"; };
> +
> +  configFile = pkgs.writeText "appsettings.json" (builtins.toJSON configAttrs);

`formats.json` pretty-prints the generated json to make it more readable, but most importantly `(formats.json {}).type` is pretty to close to what json can actually do—unlike `attrs` which allows everything as long as it's a value in an attrset. this makes for better error messages if eg a function sneaks in.
