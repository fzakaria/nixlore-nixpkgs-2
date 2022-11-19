From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Sat, 19 Nov 2022 00:13:49 +0000
Message-ID: <201579.rc1026988426@nixpkgs.nixlore.dev>
In-Reply-To: <201579.patch.e5228a210cf0@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.patch.e5228a210cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1026988426
X-GitHub-Login: SuperSandro2000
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

This should be in the package and use fetchFromGitHub
