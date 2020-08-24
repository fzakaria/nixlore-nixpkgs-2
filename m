From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc doesn't build on Raspberry Pi 4
Date: Mon, 24 Aug 2020 10:18:28 +0000
Message-ID: <96154.c679041383@nixpkgs.nixlore.dev>
In-Reply-To: <96154@nixpkgs.nixlore.dev>
References: <96154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96154#issuecomment-679041383
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently testing building pandoc with the offending haskell library, trifecta, set not to run its tests:

In `pkgs/development/haskell-modules/configuration-common.nix`:
```
trifecta = if (pkgs.stdenv.hostPlatform.isAarch64) then dontCheck super.trifecta else super.trifecta;
```

I'm also testing whether building trifecta with GCH 8.10.2 helps, as I suspect:
```
$ nix-env -iA nixos.haskell.packages.ghc8102.trifecta
```

I'll report back once these builds end; it seems that they might take a while.
