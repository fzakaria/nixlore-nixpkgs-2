From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.luks: add reusePassphrases support for YubiKey 2FA
Date: Sat, 09 Jan 2021 20:52:10 +0000
Message-ID: <107402.rc554471549@nixpkgs.nixlore.dev>
In-Reply-To: <107402.patch.1c9b2f18ced6@nixpkgs.nixlore.dev>
References: <107402@nixpkgs.nixlore.dev> <107402.patch.1c9b2f18ced6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107402#discussion_r554471549
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -254,8 +254,27 @@ let
> [...]
> +                    # Try reading it from /dev/console with a timeout
> +                    IFS= read -t 1 -r k_user
> +                    if [ -n "$k_user" ]; then
> +                       ${if luks.reusePassphrases then ''
> +                         # Remember it for the next device
> +                         echo -n "$k_user" > /crypt-ramfs/k_user
> +                       '' else ''
> +                         # Don't save it to ramfs. We are very paranoid

(unrelated)

paranoid about someone dousing your computer in liquid nitrogen and taking out all the RAM? if an attacker has this much liquid nitrogen you got much bigger problems :laughing:
