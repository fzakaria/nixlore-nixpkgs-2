From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Wed, 16 Mar 2022 06:24:51 +0000
Message-ID: <149241.rc827664253@nixpkgs.nixlore.dev>
In-Reply-To: <149241.rc820619880@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev> <149241.rc820619880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#discussion_r827664253
X-GitHub-Login: jmbaur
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

Actually, not it does not! This could use bash process substitution to read from an environment variable so that `--pin-source` will work. From the behavior I have seen, `--pin-source` requires the source to be a file. If process substitution is used, the pin doesn't have to be written to `/crypt-ramfs/...` and then conditionally removed.
