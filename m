From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: 0.19.0 -> 0.20.1
Date: Sun, 17 Apr 2022 18:08:07 +0000
Message-ID: <168781.c1100925709@nixpkgs.nixlore.dev>
In-Reply-To: <168781@nixpkgs.nixlore.dev>
References: <168781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168781#issuecomment-1100925709
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed a bug about the many-to-one correspondence here: https://github.com/NixOS/nix/issues/6414

> `nix to-sri --type sha256 <SHA256>` seems to convert it just fine.

That works on Nix 2.3.16, but not on 2.5.1! This is exactly why I gave up on SRI before, but I've got it now:
```console
$ nix --version
nix (Nix) 2.5.1

$ nix to-sri --type sha256 000000000000000000000000000000000000000000000000000000000000000
error: 'to-sri' is not a recognised command
Try 'nix --help' for more information.

$ nix hash to-sri --type sha256 000000000000000000000000000000000000000000000000000000000000000
error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override

$ nix --extra-experimental-features hash to-sri --type sha256 000000000000000000000000000000000000000000000000000000000000000
warning: unknown experimental feature 'hash'
error: 'to-sri' is not a recognised command
Try 'nix --help' for more information.

# gotta supply an argument to the flag

$ nix --extra-experimental-features nix-command hash to-sri --type sha256 0000000000000000000000000000000000000000000000000000000000000000
sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
```
Anyway, I'll approve the PR since it's working. I'll test nix-update with `hash` and `cargoHash` options and may open an issue there.

Thanks for handling this update!
