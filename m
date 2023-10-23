From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Mon, 23 Oct 2023 17:07:02 +0000
Message-ID: <252071.rc1368996697@nixpkgs.nixlore.dev>
In-Reply-To: <252071.rc1368884102@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev> <252071.rc1368884102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#discussion_r1368996697
X-GitHub-Login: vs49688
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

> AFAIU GRANTs aren't dropped here when removed from the configuration, right?

Correct.

> I'm not sure if there's a reasonable way to implement that, but if not then it should be warned about this behavior in at least the option's description.

There's not, we're dealing with an inherently stateful system. Nix can only do so much in that regard.

I had planned to add it to the description, I just wanted to nail down what we actually want with this PR before I continued.
