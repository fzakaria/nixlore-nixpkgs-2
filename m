From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add cachix-agent service
Date: Tue, 18 Jan 2022 09:14:17 +0000
Message-ID: <155009.rc786548134@nixpkgs.nixlore.dev>
In-Reply-To: <155009.rc784916395@nixpkgs.nixlore.dev>
References: <155009@nixpkgs.nixlore.dev> <155009.rc784916395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155009#discussion_r786548134
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-agent/default.nix b/nixos/modules/services/system/cachix-agent/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      path = [ config.nix.package ];
> +      wantedBy = [ "multi-user.target" ];
> +      # don't restart while changing
> +      reloadIfChanged = true;
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        EnvironmentFile = cfg.credentialsFile;
> +        ExecStart = "${cfg.package}/bin/cachix deploy agent ${cfg.name} ${if cfg.profile != null then profile else ""}";

Both of these options only allow for alphanumberic chars, so I'm not sure this applies :)

About systemd credentials, I'm happy to add support later on.
