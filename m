From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some plugins for haskell-language-server 8.10.7 are missing
Date: Sat, 04 Jun 2022 22:00:15 +0000
Message-ID: <168064.c1146691884@nixpkgs.nixlore.dev>
In-Reply-To: <168064@nixpkgs.nixlore.dev>
References: <168064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168064#issuecomment-1146691884
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjrussell Let’s continue here, because this now definitely a downstream problem.

I have been told that the monthly hls releases aren‘t a thing anymore, so the wait could probably be longer than I anticipated.

Pulling in the patch into nixpkgs is not super trivial depending on your experience, but I will gladly help and am reachable in #haskell:nixos.org on matrix.

The way to go would be this: go the pkgs/development/haskell-modules/configuration-ghc-8.10.nix file and search the hls-hlint-plugin override. Remove my overrideCabal call for the misguided sed based patch and instead do a appendPatch + fetchpatch combo for the #2854 PR from hls repo as for example seen a few lines earlier in the same file. You will need the `relative` option to fetchpatch to restrict it to the hls-hlint-plugin patch.

Don‘t hesitate to ask if anything is unclear.
