From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:21:07 +0000
Message-ID: <221075.rc1134675069@nixpkgs.nixlore.dev>
In-Reply-To: <221075.rc1134665455@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.rc1134665455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1134675069
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.greetd.enable = true;
> +
> +    environment.etc = {
> +      "greetd/regreet.toml".source = settingsType.generate "regreet.toml" cfg.settings;
> +      "greetd/regreet.css".source = pkgs.writeText "regreet.css" cfg.extraCss;

Sure, I'll try to modify the functionality of the toml settings as well.



> Does `pkgs.writeText` allow for a `lib.types.path` to be passed as a second parameter? I was expecting to see this line changed to

I forgot :sweat_smile:
