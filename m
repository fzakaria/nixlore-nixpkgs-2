From: "evanrelf" <evanrelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Wed, 28 Apr 2021 06:30:01 +0000
Message-ID: <120940.rc621852653@nixpkgs.nixlore.dev>
In-Reply-To: <120940.patch.422f3a4ef34e@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.patch.422f3a4ef34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r621852653
X-GitHub-Login: evanrelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -0,0 +1,174 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      requires = lib.mkIf (!(isPathType cfg.repository)) [ "network-online.target" ];
> +
> +      environment.GIT_SSH_COMMAND = lib.mkIf (!(isNull cfg.sshKeyFile))
> +        "${pkgs.openssh}/bin/ssh -i ${lib.escapeShellArg cfg.sshKeyFile}";
> +
> +      serviceConfig.X-RestartIfChanged = false;

I'd use `systemd.services.<name>.restartIfChanged` instead.
