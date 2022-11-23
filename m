From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Wed, 23 Nov 2022 02:36:09 +0000
Message-ID: <201579.rc1029976143@nixpkgs.nixlore.dev>
In-Reply-To: <201579.rc1026988426@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.rc1026988426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1029976143
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asphyxia-core.nix b/nixos/modules/services/games/asphyxia-core.nix
> @@ -0,0 +1,158 @@
> [...]
> +    exec -a $CONFIG_DIR/asphyxia-core ${cfg.package}/bin/asphyxia-core -d /var/lib/asphyxia-core
> +  '';
> +
> +  corePlugins = pkgs.fetchgit {
> +    url = "https://github.com/asphyxia-core/plugins";
> +    rev = "81630a86a299fd278b86b04dd94ece0b36525b2f";
> +    sha256 = "sha256-HNtVzlnGbOqXWVbyRqV4sJWOGk9srARPx7vAjmAh4QY=";
> +  };

I can use fetchFromGithub, but the package has no use for these.
Due to a quirk of how Asphyxia is built, it will look for its own execution path in argv[0] and use that to determine the folder from which to load plugins & config files. Because of this, it's useless to place the plugins in the nix store, since that's read-only - which means users won't be able to put a config file in there, or customize any of the options.
