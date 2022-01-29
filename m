From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Sat, 29 Jan 2022 03:48:03 +0000
Message-ID: <149241.rc794993796@nixpkgs.nixlore.dev>
In-Reply-To: <149241.rc785432098@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev> <149241.rc785432098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#discussion_r794993796
X-GitHub-Login: jmbaur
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

Good catch. I pushed up a change that fixes this.
