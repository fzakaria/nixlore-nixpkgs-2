From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.luks: add reusePassphrases support for YubiKey 2FA
Date: Sat, 09 Jan 2021 20:53:31 +0000
Message-ID: <107402.rc554471667@nixpkgs.nixlore.dev>
In-Reply-To: <107402.patch.1c9b2f18ced6@nixpkgs.nixlore.dev>
References: <107402@nixpkgs.nixlore.dev> <107402.patch.1c9b2f18ced6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107402#discussion_r554471667
X-GitHub-Login: vikanezrimaya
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

how does this file exist if it's created on L269 which is behind an opposite conditional?
