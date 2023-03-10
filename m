From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cabal-paths patch for ghc 9.2.x
Date: Fri, 10 Mar 2023 21:02:11 +0000
Message-ID: <216857.c1464467666@nixpkgs.nixlore.dev>
In-Reply-To: <216857@nixpkgs.nixlore.dev>
References: <216857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216857#issuecomment-1464467666
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following commands worked for me on `aarch64-darwin`:

```bash
❯ nix run .#haskell.packages.ghc924.ormolu.bin
❯ nix run .#haskell.packages.ghc924.ghcid.bin -- --help
❯ nix run .#haskell.packages.ghc924.niv.bin
❯ nix run .#haskell.packages.ghc924.citeproc.bin -- --help
```

attempting to run `haskell.packages.ghc924.nfc[.bin]` threw an error, and when I inspected the nix store folder, I saw the same no-`bin` contents as here: https://github.com/NixOS/nixpkgs/pull/216857#issuecomment-1436120281
