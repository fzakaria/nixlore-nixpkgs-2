From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add renewKey option
Date: Wed, 20 Oct 2021 09:21:14 +0000
Message-ID: <107038.rc732577739@nixpkgs.nixlore.dev>
In-Reply-To: <107038.rc732575094@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev> <107038.rc732575094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038#discussion_r732577739
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -277,39 +277,42 @@ let
> [...]
> +
> +          if [ ! -z "$k_user" ]; then
> +              new_k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
> +          else
> +              new_k_luks="$(echo | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
> +          fi
> +
> +          echo -n "$new_k_luks" | hextorb > /crypt-ramfs/new_key

Shall we proceed with these suggestions in another PR since this one is just to add the renewKey option?
