From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Mon, 21 Dec 2020 21:42:40 +0000
Message-ID: <107342.rc546944136@nixpkgs.nixlore.dev>
In-Reply-To: <107342.rc546922031@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev> <107342.rc546922031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#discussion_r546944136
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -16,12 +16,79 @@ let
> [...]
> +            description = "List of dependencies. The script will run after these.";
> +          };
> +        text = mkOption
> +          { type = types.lines;
> +            description = "The content of the script.";
> +          };
> +      };
> +    in either str (submodule { options = scriptOptions; });

Implementation taken directly from `system.activationScript`, so I didn't think too hard about it. Thanks for the recommendation.
