From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 04 Jul 2021 22:35:45 +0000
Message-ID: <119719.rc663565351@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619719617@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619719617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663565351
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +    };
> +  };
> +
> +  ###### Implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.etc."seafile/ccnet.conf".source = ccnetConf;

Another option is to store the config files in `/var/lib/seafile` so that secrets can be substituted into them with `envsubst`.
I think using etc is good here though, there a reason the `environment.etc` option exists. And multiple seafile components require access to ccnet config and seafile config, so its easier to point them to `/etc/seafile` when setting them up in the future.
