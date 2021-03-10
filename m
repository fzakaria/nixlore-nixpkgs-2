From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: remove useless $new_k_luks
Date: Wed, 10 Mar 2021 22:46:39 +0000
Message-ID: <115832.rc591927953@nixpkgs.nixlore.dev>
In-Reply-To: <115832.patch.1599c37a6b71@nixpkgs.nixlore.dev>
References: <115832@nixpkgs.nixlore.dev> <115832.patch.1599c37a6b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115832#discussion_r591927953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -294,13 +294,11 @@ let
> [...]
> -        fi
> -
> -        echo -n "$new_k_luks" | hextorb > /crypt-ramfs/new_key
> +        if [ -n "$k_user" ]; then
> +	          echo -n "$k_user"
> +	      else
> +	          echo
> +	      fi | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response > /crypt-ramfs/new_key

```suggestion
	          echo fi | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response > /crypt-ramfs/new_key
```
?
