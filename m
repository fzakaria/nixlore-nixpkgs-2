From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add bypassWorkqueues
Date: Sun, 11 Apr 2021 21:50:56 +0000
Message-ID: <118114.rc611250821@nixpkgs.nixlore.dev>
In-Reply-To: <118114.rc611248982@nixpkgs.nixlore.dev>
References: <118114@nixpkgs.nixlore.dev> <118114.rc611248982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118114#discussion_r611250821
X-GitHub-Login: ncfavier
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

I'm not sure that's necessary since this just an enumeration of the options in the `boot.initrd.luks.devices.<name>` submodule, and `openCommand` is only applied to such submodules. It seems like this line started as just `{ name, device }:`, and then people kept adding arguments without bothering to refactor it.

I could however remove `with dev;` and use explicit `dev.` everywhere.

Waiting for more feedback.
