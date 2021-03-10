From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add renewKey option
Date: Wed, 10 Mar 2021 19:55:04 +0000
Message-ID: <107038.rc591827708@nixpkgs.nixlore.dev>
In-Reply-To: <107038.patch.01beccd54d0e@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev> <107038.patch.01beccd54d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038#discussion_r591827708
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -277,38 +277,40 @@ let
> [...]
> +
> +          if [ ! -z "$k_user" ]; then
> +              new_k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
> +          else
> +              new_k_luks="$(echo | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
> +          fi
> +
> +          echo -n "$new_k_luks" | hextorb > /crypt-ramfs/new_key

afaik, the shell variable "$new_k_luks" isn't used after this.
```suggestion
          if [ -n "$k_user" ]; then
              echo -n "$k_user"
          else
              echo
          fi | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response > /crypt-ramfs/new_key
```
(untested)
