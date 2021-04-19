From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 19 Apr 2021 12:12:44 +0000
Message-ID: <119719.rc615793311@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615793311
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +  cfg = config.services.seafile;
> +
> +  ccnetConf = pkgs.writeText "ccnet.conf" ''
> +    [General]
> +    SERVICE_URL = ${cfg.serviceUrl}
> +  '';
> +
> +  seafileConf = pkgs.writeText "seafile.conf" ''

I think it would be beneficial to provide a `settings` like option instead. See [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) for details, and feel free to ping me if you need a hand.
