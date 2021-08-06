From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2Nix: Use wrapped cabal2nix
Date: Fri, 06 Aug 2021 09:28:18 +0000
Message-ID: <108248.c894132528@nixpkgs.nixlore.dev>
In-Reply-To: <108248@nixpkgs.nixlore.dev>
References: <108248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108248#issuecomment-894132528
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should be fixed with cabal2nix 2.18.0 indeed (<https://github.com/NixOS/cabal2nix/pull/489>). To be precise it was a mistake in the fetching logic where the file “fetcher” would signal it was not applicable to the given URL/path instead of failing because it was able to access the path, but missing the cabal file.

Now the failure looks like this:
```
nix-repl> :b haskellPackages.haskellSrc2nix { name = "foo"; src = ./.; }
builder for '/nix/store/nlld1psymr14dwldlv2dib8fc7ds1qri-cabal2nix-foo.drv' failed with exit code 1; last 2 log lines:
  installing
  cabal2nix: user error (*** Found neither a .cabal file nor package.yaml. Exiting.)
```
