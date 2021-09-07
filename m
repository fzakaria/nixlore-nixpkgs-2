From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Tue, 07 Sep 2021 16:28:18 +0000
Message-ID: <105910.rc703661569@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r703661569
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -451,11 +464,85 @@ if [ "$action" = dry-build ]; then
> [...]
> +            kernel_version="$(jq -aR <<< "$kernel_version")"
> +            configurationRevision="$(jq -aR <<< "$configurationRevision")"
> +            echo "{ \"generation\": $generation_number, \"date\": $build_date, \"nixosVersion\": $nixos_version, \"kernelVersion\": $kernel_version, \"configurationRevision\": $configurationRevision, \"current\": $current_generation_tag}"
> +        fi
> +    }
> +
> +    find $(dirname $profile) -regex "$profile-[0-9]+-link" |
> +        sort |

I think something like `sort -rg` is more appropriate here?
At least on my system I get this order:
``
100
101
102
103
104
105
106
107
108
109
110
95
96
97
98
99
``
