From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 15 Feb 2021 17:51:19 +0000
Message-ID: <112322.rc576351556@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576306636@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576306636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r576351556
X-GitHub-Login: midchildan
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

FWIW `restartTriggers` can contain anything that can be converted to a string, though a store path would have the benefit of being significantly shorter than the full contents of `cfg.settings`.

From the commit that introduced `restartTriggers`:

> The triggers are just arbitrary strings that are included in the unit
under X-Restart-Triggers.  The idea is that if they change between reconfigurations, switch-to-configuration will restart the unit because its store path changed.

https://github.com/NixOS/nixpkgs/commit/b606165bd9d4c8a1f82160f67bd541f064ed1ddc
