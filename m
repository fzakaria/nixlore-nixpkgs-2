From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mx-puppet-discord: add module
Date: Sat, 10 Jul 2021 03:21:59 +0000
Message-ID: <129749.rc667282060@nixpkgs.nixlore.dev>
In-Reply-To: <129749.patch.040129fa318a@nixpkgs.nixlore.dev>
References: <129749@nixpkgs.nixlore.dev> <129749.patch.040129fa318a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129749#discussion_r667282060
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mx-puppet-discord.nix b/nixos/modules/services/misc/mx-puppet-discord.nix
> @@ -0,0 +1,122 @@
> [...]
> +        UMask = 0027;
> +
> +        ExecStart = ''
> +          ${pkgs.mx-puppet-discord}/bin/mx-puppet-discord -c ${settingsFile}
> +        '';
> +      };
> +
> +      restartTriggers = [ settingsFile ];

This doesn't do what you think it does. It actually does nothing. It simply ensures the path in the nix store to this file exists in the `systemd` service as a string. Every time you change the config you get a new path in the nix store so switching configurations forces the service to restart - only because it is a new service file. Since you already included the path in your service this is redundant and can be removed.
