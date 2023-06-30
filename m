From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 30 Jun 2023 19:40:31 +0000
Message-ID: <105910.rc1248226673@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc1248223632@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc1248223632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r1248226673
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

```
Generation  Build-date               NixOS version           Kernel  Configuration Revision
9           Tue 2023-06-20 15:03:54  23.11.20230618.09c81a9  6.3.8   dirty
8           Tue 2023-06-20 14:27:04  23.11.20230618.09c81a9  6.3.8   40004285a151ec03048c826bc82b5fa34cf73ff0
7           Tue 2023-06-20 14:14:45  23.11.20230618.09c81a9  6.1.34  dirty
6           Tue 2023-06-20 14:05:13  23.11.20230618.09c81a9  6.1.34  dirty
5           Tue 2023-06-20 13:16:19  23.11.20230618.09c81a9  6.3.8   dirty
4           Tue 2023-06-20 12:58:30  23.11.20230618.09c81a9  6.3.8   dirty
3           Tue 2023-06-20 11:53:36  23.05.1139.572d2693045  6.1.34
2           Tue 2023-06-20 10:03:19  23.05.1139.572d2693045  6.1.34
1           Mon 2023-06-19 16:05:32  23.05.1123.aaef163eac7  6.1.34
11          Tue 2023-06-20 18:52:13  23.11.20230618.09c81a9  6.3.8   0f020d3fbaae0e0972911a0a786891998c58ef03  (current)
10          Tue 2023-06-20 18:43:05  23.11.20230618.09c81a9  6.3.8   e6dc04fa457e207b19c62bb3b66dd2b1796a9417
```
