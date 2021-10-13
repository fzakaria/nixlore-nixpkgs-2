From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 20:25:29 +0000
Message-ID: <141549.rc728420681@nixpkgs.nixlore.dev>
In-Reply-To: <141549.rc728402783@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.rc728402783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728420681
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -173,6 +188,7 @@ in
>                ${cfg.package}/bin/dockerd \
>                  --group=docker \
>                  --host=fd:// \
> +                --config-file=${daemonConfigFile} \
>                  --log-driver=${cfg.logDriver} \
>                  ${optionalString (cfg.storageDriver != null) "--storage-driver=${cfg.storageDriver}"} \

It's ok with me, unless the `docker` maintainers have another preference. (I maintain `dockerTools`, not `docker`, but I was intrigued by this pr)
Just make sure to keep the config file addition and refactoring changes as separate commits.
