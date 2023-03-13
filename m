From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/luksroot.nix: fallback on invalid keyfile
Date: Mon, 13 Mar 2023 21:56:16 +0000
Message-ID: <179836.rc1134656176@nixpkgs.nixlore.dev>
In-Reply-To: <179836.rc1087032929@nixpkgs.nixlore.dev>
References: <179836@nixpkgs.nixlore.dev> <179836.rc1087032929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179836#discussion_r1134656176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -206,19 +206,18 @@ let
> [...]
> -            echo " - failing back to interactive password prompt"
> -            do_open_passphrase
>          fi
> -        '' else ''
> -        do_open_passphrase
> +        echo " - failing back to interactive password prompt"
>          ''}
> +        do_open_passphrase

I am not familiar with the code, I just did a best guess.
