From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar: init at unstable-2021-01-12
Date: Sat, 27 Jun 2020 19:41:30 +0000
Message-ID: <91677.rc446560417@nixpkgs.nixlore.dev>
In-Reply-To: <91677@nixpkgs.nixlore.dev>
References: <91677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91677#discussion_r446560417
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/polar.nix b/nixos/modules/programs/polar.nix
> @@ -0,0 +1,22 @@
> [...]
> +      enable = mkEnableOption "Whether to install polar with udev rules.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.polar ];
> +    # See: https://github.com/cmaion/polar/blob/master/pkg/99-polar.rules
> +    services.udev.extraRules = ''

If your package installs the rule file into `lib/udev/rules.d`, then setting the option `services.udev.packages = [ pkgs.polar ]` is sufficient. This avoids copying code and you can maybe consider to drop the module.
