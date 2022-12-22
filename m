From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Thu, 22 Dec 2022 20:09:35 +0000
Message-ID: <206179.rc1055813513@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1055695593@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1055695593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1055813513
X-GitHub-Login: roberth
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

`generateText` _is_ relevant for the trusted evaluator kind of secrets deployment that nixops supports. That's not how it's used here though.
