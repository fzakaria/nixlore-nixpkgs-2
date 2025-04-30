From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: remove useless $new_k_luks
Date: Wed, 30 Apr 2025 14:50:37 +0000
Message-ID: <115832.rc2068840008@nixpkgs.nixlore.dev>
In-Reply-To: <115832.patch.1599c37a6b71@nixpkgs.nixlore.dev>
References: <115832@nixpkgs.nixlore.dev> <115832.patch.1599c37a6b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115832#discussion_r2068840008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -408,13 +408,12 @@ let
> [...]
> -                new_k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $new_iterations $new_response | rbtohex)"
> +            if [ -n "$k_user" ]; then
> +                echo -n $k_user
>              else
> -                new_k_luks="$(echo | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $new_iterations $new_response | rbtohex)"
> -            fi
> +                echo
> +            fi | pbkdf2-sha512 ${toString dev.yubikey.keyLength} $new_iterations $new_response > /crypt-ramfs/new_key

Do we need the rbtohex? Edit: oh wait, we undo it in line 417
