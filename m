From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Sun, 25 Sep 2022 11:22:38 +0000
Message-ID: <176691.rc979393632@nixpkgs.nixlore.dev>
In-Reply-To: <176691.patch.c2cc9aeafdc4@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.patch.c2cc9aeafdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r979393632
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
> @@ -0,0 +1,162 @@
> [...]
> +    description = lib.mdDoc ''
> +      Overrides for the systemd service. Can be used to adjust the sandboxing options.
> +    '';
> +    example = {
> +      ProtectHome = false;
> +    };
> +    default = {};
> +  };

I definitely think this option is useful. I did, however, never see this option for any other module which makes me wonder if there's any convention for such an option (or if one should just use `systemd.services.${serviceName}.serviceConfig`).
