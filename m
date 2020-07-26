From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 26 Jul 2020 07:38:37 +0000
Message-ID: <92936.rc460492426@nixpkgs.nixlore.dev>
In-Reply-To: <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r460492426
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
> @@ -0,0 +1,61 @@
> [...]
> +          The package used for the yubikey-agent daemon.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = {
> +    environment.systemPackages = [ cfg.package ];

@vcunat oops! Thanks for the report. I guess a quick fix would be to only add yubikey-agent to `environment.systemPackages` and `systemd.packages` conditionally on `cfg.enable` (which we should have done anyway).

Longer term, it’d be better to make it build on i686 but I think unblocking the build is more important right now. Unfortunately I’m afk for the next few hours so can’t immediately raise a PR to fix.
