From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Sat, 03 Apr 2021 13:12:46 +0000
Message-ID: <118294.rc606663519@nixpkgs.nixlore.dev>
In-Reply-To: <118294.patch.5a17f82ff5f1@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev> <118294.patch.5a17f82ff5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#discussion_r606663519
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
> @@ -0,0 +1,105 @@
> [...]
> +      type = types.int;
> +      default = 1;
> +      description = ''
> +        The virtual console (tty) that greetd should use. This option also disables getty on that tty.
> +      '';
> +    };
> +
> +    restart = mkOption {

Does it make more sense to automatically do this for the sysadmin?

`serviceConfig.Restart = mkDefault cfg.settings.initial_session or false;`
