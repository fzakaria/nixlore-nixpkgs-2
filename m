From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logiops init
Date: Sat, 28 Aug 2021 07:45:12 +0000
Message-ID: <124158.rc697831053@nixpkgs.nixlore.dev>
In-Reply-To: <124158.rc637952559@nixpkgs.nixlore.dev>
References: <124158@nixpkgs.nixlore.dev> <124158.rc637952559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124158#discussion_r697831053
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,139 @@
> [...]
> +        Type = "simple";
> +        ExecStart = "${pkgs.logiops}/bin/logid";
> +        User = "root";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        Restart = "on-failure";
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ pkgs.logiops ];

Is it redundant because I'm already referencing the package in the `ExecStart` line?

Restarting on `cfg.extraConfig` is a good idea, as a user I would expect changes to the config to take effect once I've rebuilt NixOS (currently it doesn't).
