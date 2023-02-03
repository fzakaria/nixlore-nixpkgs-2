From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Fri, 03 Feb 2023 23:08:01 +0000
Message-ID: <176828.rc1096363880@nixpkgs.nixlore.dev>
In-Reply-To: <176828.rc1096286338@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.rc1096286338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1096363880
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -212,13 +227,28 @@ let
> [...]
> +            if [ $cs_status -ne 0 ]; then
> +              echo "Key File ${dev.keyFile} failed!"
> +              if ! try_empty_passphrase; then
> +                ${if dev.fallbackToPassword then "echo" else "die"} "${dev.keyFile} is unavailable"
> +                echo " - failing back to interactive password prompt"
> +                do_open_passphrase
> +              fi
> +            fi

Added this for the case that you would want multiple ways of unlocking a disk
