From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.luks: add reusePassphrases support for YubiKey 2FA
Date: Thu, 04 Feb 2021 12:51:11 +0000
Message-ID: <107402.rc570198091@nixpkgs.nixlore.dev>
In-Reply-To: <107402.rc568917823@nixpkgs.nixlore.dev>
References: <107402@nixpkgs.nixlore.dev> <107402.rc568917823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107402#discussion_r570198091
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -254,8 +254,27 @@ let
> [...]
> +            while true; do
> +                if [ -e /crypt-ramfs/k_user ]; then
> +                    echo "reused"
> +                    k_user=$(cat /crypt-ramfs/k_user)
> +                    break
> +                else
> +                    # Try reading it from /dev/console with a timeout
> +                    IFS= read -t 1 -r k_user

Thank you for your review!

Increasing it would certainly save a few iterations for many users, but otherwise I’m not sure what difference it makes. Would you advise increasing it for all three scenarios (not only YubiKey but also [passphrase](https://github.com/NixOS/nixpkgs/blob/0ed35bd664b6110d231d139a72a4a0df05c8ccd7/nixos/modules/system/boot/luksroot.nix#L172) and [GPG Card](https://github.com/NixOS/nixpkgs/blob/0ed35bd664b6110d231d139a72a4a0df05c8ccd7/nixos/modules/system/boot/luksroot.nix#L372))?
