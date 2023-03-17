From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-fhs-userenv-bubblewrap: Preserve symlinks in /etc
Date: Fri, 17 Mar 2023 14:28:42 +0000
Message-ID: <183874.rc1140310369@nixpkgs.nixlore.dev>
In-Reply-To: <183874.patch.42ef5ded0677@nixpkgs.nixlore.dev>
References: <183874@nixpkgs.nixlore.dev> <183874.patch.42ef5ded0677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183874#discussion_r1140310369
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -126,9 +127,21 @@ let
>            continue
>          fi
>          ro_mounts+=(--ro-bind "$i" "/etc$path")
> +        etc_blacklist+=("/etc$path")
>        done
>      fi
>  
> +    for i in ${etcBindEntries}; do

```suggestion
    for i in ${lib.escapeShellArgs etcBindEntries}; do
```
