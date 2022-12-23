From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Fri, 23 Dec 2022 20:23:38 +0000
Message-ID: <206179.rc1056635294@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1055695593@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1055695593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1056635294
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -10,25 +10,32 @@ let
> [...]
> +  };
>  
> -    ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
> -  '';
> +  configFile = pkgs.writeText "app.ini" (
> +    format.generateText cfg.settings
> +    + lib.optionalString (cfg.extraConfig != null && extraConfig != "") "\n${extraConfig}"
> +  );

@roberth I think the secret content should be concatenated using `cat` at runtime then, still not during evaluation
