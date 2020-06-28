From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar: init at unstable-2021-01-12
Date: Sun, 28 Jun 2020 15:45:25 +0000
Message-ID: <91677.rc446666121@nixpkgs.nixlore.dev>
In-Reply-To: <91677.rc446560417@nixpkgs.nixlore.dev>
References: <91677@nixpkgs.nixlore.dev> <91677.rc446560417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91677#discussion_r446666121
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

Good question, I don't know. Personally, I like that even such small settings are in NixOS. Reduces the amount of reading stuff here and there when trying to set up some program or service. But as the user would anyway need to figure out that they need to use `programs.polar` instead of `pkgs.polar`, the amount of things to figure out isn't that much reduced. But still, personally, I like having this kind of `programs` settings because I often search under `programs` when I'm installing an app to see if I should use that instead of `pkgs`. But I don't know about the general policy.
