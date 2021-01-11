From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.luks: add reusePassphrases support for YubiKey 2FA
Date: Mon, 11 Jan 2021 03:48:02 +0000
Message-ID: <107402.rc554676512@nixpkgs.nixlore.dev>
In-Reply-To: <107402.rc554471667@nixpkgs.nixlore.dev>
References: <107402@nixpkgs.nixlore.dev> <107402.rc554471667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107402#discussion_r554676512
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -268,6 +287,11 @@ let
>  
>              if [ $? == 0 ]; then
>                  opened=true
> +                ${if luks.reusePassphrases then ''
> +                  # We don't rm here because we might reuse it for the next device
> +                '' else ''
> +                  rm -f /crypt-ramfs/k_user

Nice catch! I agree that at this point the conditional seems unnecessary. Here is some context:

- [a9d69a74d6e](https://github.com/NixOS/nixpkgs/commit/a9d69a74d6edb6bcca29b1189d4bc3b203ecaf25) by @oxij initially introduced this logic for function `do_open_passphrase` along with script `cryptsetup-askpass`, which performs the passphrase redirection without a conditional. This script was referenced in a comment ("ask cryptsetup-askpass", L109) in the aforementioned function but not actually executed there.
- [147621f7db6](https://github.com/NixOS/nixpkgs/commit/147621f7db67344b781c6626b88ff6d0bad7aa70) by @marenz2569 later duplicated the conditional in question as-is for function `do_open_gpg_card`.

Noticing the above points, I simply followed suit and duplicated the conditional in question here for function `do_open_yubikey`. As a newcomer considering this file’s history, this somehow seemed the safer bet.

Edit: Reformatted for clarity
