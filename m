From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 15 Feb 2021 17:38:32 +0000
Message-ID: <112322.rc576345926@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576306636@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576306636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576345926
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,68 @@
> [...]
> +          assertion = !lib.isStorePath cfg.intermediatePasswordFile;
> +          message = "`services.step-ca.intermediatePasswordFile` points to a file in the nix store. You should use a quoted absolute path to prevent this.";
> +        }];
> +
> +      systemd.packages = [ pkgs.step-ca ];
> +
> +      # configuration file indirection is needed to support reloading
> +      environment.etc."smallstep-ca.json".source = configFile;

`Environment = [ "" "SMALLSTEP_HACK_DETECT_CONFIG_CHANGE=${configFile}" ]; # I don't know if there is a cleaner way but this forces the activation script to reload this unit on configuration updates.` - this is what `restartTriggers` is. So you want `systemd.services.step-ca.restartTriggers = [ configFile ];`. What @midchildan has may also work if `cfg.settings` is implicitly cast to a path in the nix store, but off the top of my head I'm not sure.
