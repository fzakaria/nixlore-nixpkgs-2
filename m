From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/1password-gui: init at 8.6.0
Date: Mon, 28 Feb 2022 18:53:51 +0000
Message-ID: <158670.rc816164322@nixpkgs.nixlore.dev>
In-Reply-To: <158670.rc801943093@nixpkgs.nixlore.dev>
References: <158670@nixpkgs.nixlore.dev> <158670.rc801943093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158670#discussion_r816164322
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -0,0 +1,55 @@
> [...]
> +        The 1Password derivation to use. This can be used to upgrade from the stable release that we keep in nixpkgs to the betas.
> +        '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ package ];
> +    users.groups.onepassword.gid = cfg.groupId;

that does sound ... rather problematic :confused: a static "large" gid could interfere with mutableUsers = false, so that's out immediately. adding a valid range for each gid *should* be possible but could also have unfortunate effects unless the range given are excessively large. adding that option should certainly be possible, but no idea whether it would be acceptable to others. feels like the better solution would be to somehow get 1password to accept gids < 1000 as well, but no clue what that would take :(
