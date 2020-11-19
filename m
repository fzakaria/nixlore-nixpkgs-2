From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar: init at unstable-2021-01-12
Date: Thu, 19 Nov 2020 17:54:58 +0000
Message-ID: <91677.rc527085765@nixpkgs.nixlore.dev>
In-Reply-To: <91677.rc446560417@nixpkgs.nixlore.dev>
References: <91677@nixpkgs.nixlore.dev> <91677.rc446560417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91677#discussion_r527085765
X-GitHub-Login: jluttine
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

I now removed the NixOS module and added a comment in `longDescription`.
