From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/luksroot.nix: fallback on invalid keyfile
Date: Mon, 06 Mar 2023 13:39:16 +0000
Message-ID: <179836.rc1126426866@nixpkgs.nixlore.dev>
In-Reply-To: <179836.rc1087032929@nixpkgs.nixlore.dev>
References: <179836@nixpkgs.nixlore.dev> <179836.rc1087032929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179836#discussion_r1126426866
X-GitHub-Login: Cynerd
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

@SuperSandro2000 are you ok with this explanation?
