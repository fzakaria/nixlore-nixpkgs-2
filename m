From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Tue, 08 Mar 2022 15:08:11 +0000
Message-ID: <149241.rc821757592@nixpkgs.nixlore.dev>
In-Reply-To: <149241.rc820619880@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev> <149241.rc820619880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#discussion_r821757592
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -444,12 +444,7 @@ let
>                      # Try reading it from /dev/console with a timeout
>                      IFS= read -t 1 -r pin
>                      if [ -n "$pin" ]; then
> -                       ${if luks.reusePassphrases then ''
> -                         # Remember it for the next device
> -                         echo -n "$pin" > /crypt-ramfs/passphrase
> -                       '' else ''
> -                         # Don't save it to ramfs. We are very paranoid

Oh, so not writing to it even when reuse not being enabled could break behavior, you say?
