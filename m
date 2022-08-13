From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komga: add module
Date: Sat, 13 Aug 2022 20:22:44 +0000
Message-ID: <186356.rc945186334@nixpkgs.nixlore.dev>
In-Reply-To: <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
References: <186356@nixpkgs.nixlore.dev> <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186356#discussion_r945186334
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
> @@ -0,0 +1,100 @@
> [...]
> +        User = cfg.user;
> +        Group = cfg.group;
> +
> +        Type = "simple";
> +        Restart = "on-failure";
> +        ExecStart = "${pkgs.komga}/bin/komga";
> +
> +        StateDirectory = "komga";

What if the `directory` option isn't the `default` value?

See https://github.com/NixOS/nixpkgs/pull/178154 as an example.
