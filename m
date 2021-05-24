From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logiops init
Date: Mon, 24 May 2021 13:40:16 +0000
Message-ID: <124158.rc637952559@nixpkgs.nixlore.dev>
In-Reply-To: <124158.patch.15d7e69cf282@nixpkgs.nixlore.dev>
References: <124158@nixpkgs.nixlore.dev> <124158.patch.15d7e69cf282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124158#discussion_r637952559
X-GitHub-Login: aanderse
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

This is redundant. Maybe you wanted `cfg.extraConfig` here, but I'm not sure.
