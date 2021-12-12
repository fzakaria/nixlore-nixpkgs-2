From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Sun, 12 Dec 2021 09:35:30 +0000
Message-ID: <149241.c991863681@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-991863681
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peterwilli I do like your proposed solution. There are other uses of `rm -f /crypt-ramfs/passphrase` throughout the luksroot file, including in the functions `do_open_gpg_card`, `do_open_yubikey`, and `do_open_passphrase`. Are you proposing they would also potentially need to be changed? If so, should that be handled in the separate PR, so the implementation remains consistent with other LUKS device opening strategies?

While I'm not really familiar with crypt-ramfs, I know that `rm` doesn't really delete a file but marks it as deleted until something else is being stored, overwriting that free space. It doesn't harm anything, and if there's a chance something can read memory aside from the intended processes then `shred` will definitely prevent that.

`shred` basically writes the bytes that previously occupied the file with random data so that it's harder to read back. In my opinion, especially since it's a drop-in replacement for `rm` (at least in this case), we should go with that.

It seems your pull request is the best to go with as it makes sense to keep a single implementation to keep things simple and consistent when it comes to cryptography. It seems to be the best to go with yours and replace instances of rm with `shred`.

I feel kinda bad for not realizing I should've gone with the files approach as well (since it was everywhere already), especially since I spent so much time on getting the package to work. But in the end we're all learning.
