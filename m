From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 30 Jun 2023 19:35:31 +0000
Message-ID: <105910.rc1248223632@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r1248223632
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -507,11 +520,97 @@ if [ "$action" = dry-build ]; then
> [...]
> +  \"configurationRevision\": $configurationRevision, \
> +  \"current\": $current_generation_tag\
> +}"
> +        fi
> +    }
> +
> +    find "$(dirname "$profile")" -regex "$profile-[0-9]+-link" |
> +        sort -rg |

FIXME: I thought the `-g` would take care of 1 < 2 < 10, but it is just ordered by first digit.
