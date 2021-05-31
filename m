From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Mon, 31 May 2021 12:20:08 +0000
Message-ID: <124602.rc642446809@nixpkgs.nixlore.dev>
In-Reply-To: <124602.rc642377284@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev> <124602.rc642377284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#discussion_r642446809
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -197,19 +200,70 @@ if [[ -z $noBootLoader ]]; then
> [...]
> +                if [[ -z "$user" ]]; then
> +                    continue
> +                fi
> +
> +                set +e
> +                nixos-enter --root "$mountPoint" -c "echo \"setting $user password...\" && /nix/var/nix/profiles/system/sw/bin/passwd $user"
> +                exit_code=$?
> +                set -e

It isn't.
