From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Thu, 21 Jan 2021 07:49:05 +0000
Message-ID: <109711.rc561662276@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc561593052@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc561593052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r561662276
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,352 @@
> [...]
> +let
> +  cfg = config.services.bookstack;
> +  bookstack = cfg.package;
> +  db = cfg.database;
> +  mail = cfg.mail;
> +
> +  user = cfg.user;
> +  group = config.services.nginx.group;

I'm not adding bookstack to the nginx group. The `group` variable is used in a different way here. I'll change it's name to make that more clear.
