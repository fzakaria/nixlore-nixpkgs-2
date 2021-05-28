From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Fri, 28 May 2021 00:56:07 +0000
Message-ID: <124602.rc641080569@nixpkgs.nixlore.dev>
In-Reply-To: <124602.patch.2c261befae5a@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev> <124602.patch.2c261befae5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#discussion_r641080569
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -201,15 +201,40 @@ fi
> [...]
> +                .hashedPassword == null and
> +                .initialHashedPassword == null and
> +                .initialPassword == null and
> +                .password == null and
> +                .passwordFile == null)) |
> +            .[] | .name' "$mountPoint$(readlink -f $mountPoint$system/users-groups.json)" 2> /dev/null || echo root)
> +
> +        if [ ! -z "$usersWithoutPassword" ]; then

nit: Why not use bash double bracket?
