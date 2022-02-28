From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/1password-gui: init at 8.6.0
Date: Mon, 28 Feb 2022 18:30:14 +0000
Message-ID: <158670.rc816147132@nixpkgs.nixlore.dev>
In-Reply-To: <158670.rc801943093@nixpkgs.nixlore.dev>
References: <158670@nixpkgs.nixlore.dev> <158670.rc801943093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158670#discussion_r816147132
X-GitHub-Login: savannidgerinel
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

@pennae I've discovered that we can't be *completely* random in the `gid` choice. Basically, 1Password requires that the `gid` be >= 1000. Is there a way for me to restrict that? Alternatively, would the team be open to me adding a new mechanism for restricting the `gid`, similar to `subGidRanges` that apply to users?
