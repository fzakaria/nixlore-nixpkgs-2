From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Launch GameScope/Steam session from Display Manager
Date: Sun, 23 Apr 2023 22:26:22 +0000
Message-ID: <187507.rc1174661946@nixpkgs.nixlore.dev>
In-Reply-To: <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
References: <187507@nixpkgs.nixlore.dev> <187507.patch.449fde8a09f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187507#discussion_r1174661946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -24,15 +45,31 @@ in {
> [...]
> +            (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice)
> +            {
> +              buildFHSEnv = pkgs.buildFHSEnv.override {
> +                # use the setuid wrapped bubblewrap
> +                bubblewrap = "${config.security.wrapperDir}/..";
> +              };
> +            }
> +        );

Can you please revert the formatting changes here? They make reviewing harder and I don't actually know if something here changed or not on a glance.
