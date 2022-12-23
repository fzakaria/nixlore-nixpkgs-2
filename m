From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Fri, 23 Dec 2022 20:22:32 +0000
Message-ID: <206179.rc1056634950@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1055695593@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1055695593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1056634950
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

We could also implement a `pkgs.concatFiles [ a b ]` which would just do `cat ${a} ${b}` and put the result in a new derivation. The fundamental idea of only reading the file at build time is key, since we don't actually need the string at eval-time.
