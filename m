From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (luksroot.nix) Add an option to request a pin when unlocking FIDO2 authenticator
Date: Thu, 09 Dec 2021 09:27:13 +0000
Message-ID: <141824.c989666601@nixpkgs.nixlore.dev>
In-Reply-To: <141824@nixpkgs.nixlore.dev>
References: <141824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141824#issuecomment-989666601
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PR #149241 solves this same problem, however in #149241, the device PIN is stored under `/crypt-ramfs/passphrase`, which can then be reused by other LUKS devices if `boot.initrd.luks.reusePassphrases` is true.

I like your solution in where you use RamFS since it's sort of the same thing as what I do but reusable for next LUKS devices. I guess the answer as to which PR will be the best is if the ability to reuse a pin/passphrase weighs up to the guarantee a key will only be read once by one process at a time.

In any case it's cool to see how other people tackle this problem!
