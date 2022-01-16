From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Sun, 16 Jan 2022 12:09:47 +0000
Message-ID: <149241.rc785432098@nixpkgs.nixlore.dev>
In-Reply-To: <149241.patch.9d5ebae270cc@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev> <149241.patch.9d5ebae270cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#discussion_r785432098
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -432,11 +432,39 @@ let
> [...]
> +                    break
> +                else
> +                    # Try reading it from /dev/console with a timeout
> +                    IFS= read -t 1 -r pin
> +                    if [ -n "$pin" ]; then
> +                       ${if luks.reusePassphrases then ''
> +                         # Remember it for the next device
> +                         echo -n "$pin" > /crypt-ramfs/passphrase

I think the code only works if reusePassphrases is set to true. If reusePassphrases is set to false, /crypt-ramfs/passphrase is never written and fido2luks --pin-source will point to a not existing file.
