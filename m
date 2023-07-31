From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 14:30:38 +0000
Message-ID: <246253.rc1279386351@nixpkgs.nixlore.dev>
In-Reply-To: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev> <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#discussion_r1279386351
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/dcgm.nix b/nixos/modules/services/monitoring/dcgm.nix
> @@ -0,0 +1,208 @@
> [...]
> +          # TODO(@connorbaker): What does systemd say the different between runtime and working directory are?
> +          # RuntimeDirectory = cfg.serviceAccount;
> +          # RuntimeDirectoryMode = "0755";
> +
> +          # Restart = "always";
> +          # RestartSec = "5s";
> +          # TODO(@connorbaker): What is DynamicUser?
> +          # DynamicUser = true;

I'm a bit unsure about using `DynamicUser` here. While it's usually recommended in order not to create useless system users, it comes with some limitations. Among them, is the fact that you can't make `domainSocket` have permissions of `0660`, and still be useful, because AFAIK you won't be able to add other users to the group of the socket.

It leaves you with a choice of using user + group and being able to restrict access to the socket, or leaving the socket as `0666` and running with `DynamicUser`.
