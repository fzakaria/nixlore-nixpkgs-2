From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cabal-paths patch for ghc 9.2.x
Date: Sat, 11 Mar 2023 00:19:52 +0000
Message-ID: <216857.c1464715493@nixpkgs.nixlore.dev>
In-Reply-To: <216857@nixpkgs.nixlore.dev>
References: <216857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216857#issuecomment-1464715493
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @matthewess The thing for ormolu is to be expected as you were not actually looking at the `bin` output when listing the store path. Not sure why `nix run` misbehaves here, no experience with the flakes CLI's behavior.

Good catch, you can see I figured that out for ormolu but I messed up with `nfc`. I think it must only have one oddly named binary?

```bash
❯ nix run .#haskell.packages.ghc924.nfc.bin
error: unable to execute '/nix/store/pd62xcxz72g335axy6872002fihq9qp1-nfc-0.1.1-bin/bin/nfc': No such file or directory

❯ ls /nix/store/pd62xcxz72g335axy6872002fihq9qp1-nfc-0.1.1-bin/bin/
print-mifare-uid-forever
```
