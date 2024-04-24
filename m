From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Wed, 24 Apr 2024 05:47:35 +0000
Message-ID: <149692.c2074086879@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-2074086879
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode thanks for looking into this - here's a small repro using ghc 9.6 and the `haskell-updates` branch - everything should be cached
https://github.com/alexfmpe/reproducible-segfault-rpath



Doing `nix-build`hits the seg fault, uncommenting `-dynamic` triggers the rpath error when running with `$(nix-build)/bin/a` but if you *instead* uncomment `-fwhole-archive-hs-libs` it should work.

https://github.com/alexfmpe/reproducible-segfault-rpath/blob/0f75a05fff5300c9156c84f3ea6dd1869005b154/a/a.cabal#L21-L25
