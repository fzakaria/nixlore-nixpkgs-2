From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add bypassWorkqueues
Date: Sun, 11 Apr 2021 21:33:55 +0000
Message-ID: <118114.rc611248982@nixpkgs.nixlore.dev>
In-Reply-To: <118114.patch.edfa1fcb90db@nixpkgs.nixlore.dev>
References: <118114@nixpkgs.nixlore.dev> <118114.patch.edfa1fcb90db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118114#discussion_r611248982
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -140,9 +140,12 @@ let
>      umount /crypt-ramfs 2>/dev/null
>    '';
>  
> -  openCommand = name': { name, device, header, keyFile, keyFileSize, keyFileOffset, allowDiscards, yubikey, gpgCard, fido2, fallbackToPassword, preOpenCommands, postOpenCommands,... }: assert name' == name;
> +  openCommand = name': dev: with dev; assert name' == name;

I would rather keep it explicit IMHO.
