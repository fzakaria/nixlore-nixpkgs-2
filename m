From: "mart-w" <mart-w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfel: init at 1.3.2
Date: Wed, 28 Dec 2022 18:04:49 +0000
Message-ID: <170976.rc1058514571@nixpkgs.nixlore.dev>
In-Reply-To: <170976@nixpkgs.nixlore.dev>
References: <170976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170976#discussion_r1058514571
X-GitHub-Login: mart-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xfel.nix b/nixos/modules/programs/xfel.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    services.udev.packages = [ pkgs.xfel ];
> +    environment.systemPackages = [ pkgs.xfel ];
> +    users.groups.felusers = { };
> +  };
> +
> +  meta.maintainers = with lib.maintainers [ felixsinger ];

Isn’t this missing a semicolon after `with lib.maintainers`? This might be the cause for the syntax error.
