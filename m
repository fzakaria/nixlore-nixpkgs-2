From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: chown user:group instead of user.group to fix warnings from coreutils 9.1
Date: Sun, 08 May 2022 15:17:39 +0000
Message-ID: <171703.rc867506032@nixpkgs.nixlore.dev>
In-Reply-To: <171703.patch.59a76614f321@nixpkgs.nixlore.dev>
References: <171703@nixpkgs.nixlore.dev> <171703.patch.59a76614f321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171703#discussion_r867506032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -383,9 +383,9 @@ in
>          };
>          preStart = ''
>            mkdir -p /etc/tinc/${network}/hosts
> -          chown tinc.${network} /etc/tinc/${network}/hosts
> +          chown tinc:${network} /etc/tinc/${network}/hosts
>            mkdir -p /etc/tinc/${network}/invitations
> -          chown tinc.${network} /etc/tinc/${network}/invitations
> +          chown tinc:${network} /etc/tinc/${network}/invitations

This is not correct. The group is actually called tinc.${network}.
