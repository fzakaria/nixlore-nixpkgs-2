From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.luks: add reusePassphrases support for YubiKey 2FA
Date: Tue, 02 Feb 2021 20:45:18 +0000
Message-ID: <107402.rc568917823@nixpkgs.nixlore.dev>
In-Reply-To: <107402.patch.1c9b2f18ced6@nixpkgs.nixlore.dev>
References: <107402@nixpkgs.nixlore.dev> <107402.patch.1c9b2f18ced6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107402#discussion_r568917823
X-GitHub-Login: symphorien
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

I know you copy pasted it but isn't 1 second of timeout a bit short ?
