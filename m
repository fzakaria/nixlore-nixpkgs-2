From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Mon, 31 May 2021 10:10:13 +0000
Message-ID: <124602.rc642377603@nixpkgs.nixlore.dev>
In-Reply-To: <124602.patch.2c261befae5a@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev> <124602.patch.2c261befae5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#discussion_r642377603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -197,19 +200,70 @@ if [[ -z $noBootLoader ]]; then
> [...]
> +                .password == null and
> +                .passwordFile == null)) |
> +            .[] | .name' "$mountPoint$(readlink -f $mountPoint$system/users-groups.json)" 2> /dev/null || echo root)
> +
> +        if [[ ! -z "$usersWithoutPassword" ]]; then
> +            passwd_exit_code=0
> +
> +            echo "found the following users without passwords:" $usersWithoutPassword

```suggestion
            echo "Found the following users without passwords:" $usersWithoutPassword
```
