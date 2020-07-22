From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Wed, 22 Jul 2020 22:37:17 +0000
Message-ID: <92621.rc459122683@nixpkgs.nixlore.dev>
In-Reply-To: <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r459122683
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    users.users = optionalAttrs (cfg.user == "navidrome") ({
> +      navidrome = {
> +        description = "Navidrome service user";
> +        name = cfg.user;
> +        group = cfg.group;
> +        home = dataFolder;
> +        createHome = true;

Please use `serviceConfig.StateDirectory = "navidrome";` instead.
