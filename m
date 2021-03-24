From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: remove useless $new_k_luks
Date: Wed, 24 Mar 2021 16:18:46 +0000
Message-ID: <115832.rc600643653@nixpkgs.nixlore.dev>
In-Reply-To: <115832.patch.1599c37a6b71@nixpkgs.nixlore.dev>
References: <115832@nixpkgs.nixlore.dev> <115832.patch.1599c37a6b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115832#discussion_r600643653
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -294,13 +294,11 @@ let
>  
>          new_response="$(ykchalresp -${toString yubikey.slot} -x $new_challenge 2>/dev/null)"
>  
> -        if [ ! -z "$k_user" ]; then
> -            new_k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
> +        if [ -n "$k_user" ]; then
> +            echo -n "$k_user"

This might change the behavoir.
```suggestion
            echo -n $k_user
```
would keep the old behavoir.
