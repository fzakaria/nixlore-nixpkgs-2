From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra release jobs: add haskell-language-servers
Date: Sun, 18 Jun 2023 18:15:59 +0000
Message-ID: <238403.c1596227176@nixpkgs.nixlore.dev>
In-Reply-To: <238403@nixpkgs.nixlore.dev>
References: <238403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238403#issuecomment-1596227176
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @hellwolf, for working on this. This is a bit gnarly for a casual contributor to work on, so I appreciate your effort.

I have the following feedback:

1. My best guess is, that the attribute name of the job needs to match the attribute name in nixpkgs. Therefor you should not generate `haskell-language-servers.ghc92` but instead `haskell.packages.ghc92.haskell-language-server`.
2. Try using `lib.genAttrs` instead of `foldl`.
3. I am very much in favor of building hls for all versions which we support, i.e. `810` to `96`, so I’d widden that range.
4. I suggest making that comment shorter, e.g. `build hls for all compiler versions which we support`. Or something like that, we shouldn’t clutter the file too much.
5. If people are not okay with using cluttering, the `release.nix` (I didn’t know how small it is.) we could simply create a `pkgs.haskell-language-server-for-all-ghcs` derivation. Which would also give us the required build job and might even be useful for some especially adventurous users. I have no strong preferences either way, but maybe someone else wants to voice one.
