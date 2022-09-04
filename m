From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Sun, 04 Sep 2022 12:23:30 +0000
Message-ID: <188949.rc962305007@nixpkgs.nixlore.dev>
In-Reply-To: <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.patch.6b891f4788a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r962305007
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,212 @@
> [...]
> +      # Default parameters from https://github.com/knadh/listmonk/blob/master/config.toml.sample
> +      services.listmonk.settings = {
> +        "db".max_open = mkDefault 25;
> +        "db".max_idle = mkDefault 25;
> +        "db".max_lifetime = mkDefault "300s";
> +      };
> +
> +      users.users."listmonk" = {

This doesn't make sense with `DynamicUser`. I understand what you're doing here... you shouldn't muck with user accounts this way. Aside from this likely causing issues down the road I wouldn't feel confident this is entirely secure without thinking it through.

Drop `DynamicUser` please.
