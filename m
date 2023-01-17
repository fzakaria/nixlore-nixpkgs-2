From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Tue, 17 Jan 2023 16:05:03 +0000
Message-ID: <176828.rc1072400933@nixpkgs.nixlore.dev>
In-Reply-To: <176828.rc1070671032@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.rc1070671032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1072400933
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -207,19 +207,47 @@ let
> [...]
> +            '' else ''
> +                 ${if dev.fallbackToPassword then ''
> +                      echo "${dev.keyFile} is unavailable"
> +                      echo " - falling back to interactive password prompt"
> +                      do_open_passphrase
> +                 '' else "die"}
> +            ''}
> +        fi

Looks like you are correct. I think changing `dev.fallbackToPassword` to default to `true` is the simplest fix and is the action most users will want. If a user doesn't want this then they can explicitly set this option to false
