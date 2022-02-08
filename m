From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/1password-gui: init at 8.6.0
Date: Tue, 08 Feb 2022 18:36:04 +0000
Message-ID: <158670.rc801945270@nixpkgs.nixlore.dev>
In-Reply-To: <158670.patch.66b22514e5d3@nixpkgs.nixlore.dev>
References: <158670@nixpkgs.nixlore.dev> <158670.patch.66b22514e5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158670#discussion_r801945270
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -0,0 +1,55 @@
> [...]
> +      description = ''
> +        The 1Password derivation to use. This can be used to upgrade from the stable release that we keep in nixpkgs to the betas.
> +        '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ package ];

pretty sure this (and the following instances of plain `package`) will not evaluate cleanly. did you mean `cfg.package`?
