From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 05 Feb 2021 12:36:59 +0000
Message-ID: <105910.rc570938489@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r570938489
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -485,6 +522,22 @@ else # [ -n "$rollback" ]
>      else
>          showSyntax
>      fi
> +else # [ -n "$generation" ]
> +    if [ ! -L "$profile-$generation-link" ]; then
> +        >&2 echo "Cannot find generation $generation. Run 'nixos-rebuild list-generations' to find available generations."

The convention here is to put the redirect at the end of the line
