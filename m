From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.luks: add reusePassphrases support for YubiKey 2FA
Date: Mon, 11 Jan 2021 03:46:18 +0000
Message-ID: <107402.rc554676226@nixpkgs.nixlore.dev>
In-Reply-To: <107402.rc554471549@nixpkgs.nixlore.dev>
References: <107402@nixpkgs.nixlore.dev> <107402.rc554471549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107402#discussion_r554676226
X-GitHub-Login: ctem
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

The comment about being paranoid (as well as the corresponding code) was borrowed from similar function `do_open_gpg_card`—which in turn was borrowed from `do_open_passphrase`. Paranoia must run deep within our community :laughing:
