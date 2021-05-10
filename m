From: "faulesocke" <faulesocke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB: Unable to decrypt luks2 partitions
Date: Mon, 10 May 2021 20:26:31 +0000
Message-ID: <122449.c837284467@nixpkgs.nixlore.dev>
In-Reply-To: <122449@nixpkgs.nixlore.dev>
References: <122449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122449#issuecomment-837284467
X-GitHub-Login: faulesocke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay to me it looks like we are in the following shituation:

1. The `grub-install` program isn't fully adapted yet to automatically discover that the system is using luks2. Therefore some additional parameters are required so that it includes the necessary grub modules into the image. (`--modules="luks2 part_gpt cryptodisk gcry_rijndael pbkdf2 gcry_sha512 btrfs"`)

2. This only gives us a situation where we get a grub shell during boot where we can type `cryptomount hd0,gpt1` or something to **manually** start the unlocking process.

3. If we want to automate this we have to change the built-in configuration of grub, i.e. generate our own grub image using `grub-mkimage` with the `-C` option. This has more advantages as it allows, for example, to also change the keyboard layout that is used in grub.

4. However, that image must then be manually installed to the specified disk. Maybe there exists a grub tool for this, but I haven't found one so this could be the hardest part since there are many cases to cover.

Of course the other option is to just wait for grub to properly implement this in their utilities. But this could take years...
