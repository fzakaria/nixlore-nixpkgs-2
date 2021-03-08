From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add renewKey option
Date: Mon, 08 Mar 2021 19:53:20 +0000
Message-ID: <107038.rc589704609@nixpkgs.nixlore.dev>
In-Reply-To: <107038.rc589702901@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev> <107038.rc589702901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038#discussion_r589704609
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -277,38 +277,40 @@ let
> [...]
> +              new_k_luks="$(echo | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
> +          fi
> +
> +          echo -n "$new_k_luks" | hextorb > /crypt-ramfs/new_key
> +          echo -n "$k_luks" | hextorb | ${cschange} --key-file=- /crypt-ramfs/new_key
> +
> +          if [ $? == 0 ]; then
> +              echo -ne "$new_salt\n$new_iterations" > /crypt-storage${yubikey.storage.path}

Also, this code directly comes from the current module. 
I am not sure this in the code of the PR.
