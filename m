From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: replace parentheses with braces
Date: Mon, 01 Nov 2021 08:06:41 +0000
Message-ID: <144074.rc740022261@nixpkgs.nixlore.dev>
In-Reply-To: <144074.patch.b5c4af744a76@nixpkgs.nixlore.dev>
References: <144074@nixpkgs.nixlore.dev> <144074.patch.b5c4af744a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144074#discussion_r740022261
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -575,7 +575,7 @@ in
>                        * )
>                          ${cfgZfs.package}/sbin/zfs load-key "$ds"
>                          ;;
> -                    esac) < /dev/null # To protect while read ds kl in case anything reads stdin
> +                    esac < /dev/null # To protect while read ds kl in case anything reads stdin

this comment makes us think the grouping was intentional, maybe replacing it with `{ ... }` would be better? should be fine either way though as is now.
