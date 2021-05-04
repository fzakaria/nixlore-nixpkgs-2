From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/botamusique: init
Date: Tue, 04 May 2021 01:41:45 +0000
Message-ID: <121626.rc625465533@nixpkgs.nixlore.dev>
In-Reply-To: <121626.rc625392880@nixpkgs.nixlore.dev>
References: <121626@nixpkgs.nixlore.dev> <121626.rc625392880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121626#discussion_r625465533
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/botamusique.nix b/nixos/modules/services/audio/botamusique.nix
> @@ -0,0 +1,120 @@
> [...]
> +        host = lib.mkDefault cfg.host;
> +        port = lib.mkDefault cfg.port;
> +        channel = lib.mkDefault cfg.channel;
> +      };
> +      bot = {
> +        username = lib.mkDefault cfg.username;
> +        comment = lib.mkDefault cfg.comment;
> +      };

You would move all the toplevel option definitions into the `settings` option. So it would be e.g. `services.botamusique.settings.bot.username`. Then you won't have to do the `mkDefault` thing here, and can define defaults with the options `default` argument.
