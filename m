From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Tue, 25 Jul 2023 10:20:26 +0000
Message-ID: <245184.rc1273321428@nixpkgs.nixlore.dev>
In-Reply-To: <245184.rc1272526191@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.rc1272526191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1273321428
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +    users.users = mkIf (cfg.user == "audiobookshelf") {
> +      audiobookshelf = {
> +        group = cfg.group;
> +        description = "Audiobookshelf Daemon user";
> +        isSystemUser = true;
> +      };
> +    };

~~That only happens in practice if the service is running as root. In this case because the service is running as the `audiobookshelf` user it doesn't work.~~

Edit: My mistake, you're right.
