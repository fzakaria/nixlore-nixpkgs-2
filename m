From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Tue, 17 Jan 2023 22:00:07 +0000
Message-ID: <176828.rc1072873082@nixpkgs.nixlore.dev>
In-Reply-To: <176828.rc1070671032@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.rc1070671032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1072873082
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

I'm pretty sure what I described is what already happens on current master: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/luksroot.nix#L221
