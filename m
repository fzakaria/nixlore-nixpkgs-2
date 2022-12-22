From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Thu, 22 Dec 2022 17:37:22 +0000
Message-ID: <206179.rc1055695593@nixpkgs.nixlore.dev>
In-Reply-To: <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1055695593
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

I don't think `generateText` is a good idea for the formats, but it's also not needed, because you can just do
```suggestion
  configFile = pkgs.runCommand "app-extra.ini" {
    generated = format.generate "app.ini" cfg.settings;
    inherit extraConfig;
    passAsFile = [ "extraConfig" ];
  } ''
    cat "$generated" "$extraConfigPath"
  ''
```

(might need to add an extra newline in there)
