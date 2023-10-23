From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Mon, 23 Oct 2023 15:35:55 +0000
Message-ID: <252071.rc1368884102@nixpkgs.nixlore.dev>
In-Reply-To: <252071.patch.6f6283bdf56e@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev> <252071.patch.6f6283bdf56e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#discussion_r1368884102
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -565,7 +583,11 @@ in
> [...]
>                cfg.ensureUsers
>              }
> -          '';
> +          '' + concatMapStrings (user: let
> +            userRoles = concatStringsSep "," user.ensureRoles;
> +          in ''
> +            $PSQL -tAc 'GRANT "${userRoles}" TO "${user.name}"'
> +          '') (filter (user: length user.ensureRoles != 0) cfg.ensureUsers);

AFAIU GRANTs aren't dropped here when removed from the configuration, right?
I'm not sure if there's a reasonable way to implement that, but if not then it should be warned about this behavior in at least the option's description.
