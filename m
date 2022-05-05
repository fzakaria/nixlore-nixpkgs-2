From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some plugins for haskell-language-server 8.10.7 are missing
Date: Thu, 05 May 2022 10:20:31 +0000
Message-ID: <168064.c1118393359@nixpkgs.nixlore.dev>
In-Reply-To: <168064@nixpkgs.nixlore.dev>
References: <168064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168064#issuecomment-1118393359
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we enable stylish-haskell conditionally on ghc-9, where it seems to be available?

Not at the moment it seems, HLS only supports it for GHC < 9:
```
common stylishHaskell
  if flag(stylishHaskell) && (impl(ghc < 9.0.1) || flag(ignore-plugins-ghc-bounds))
    build-depends: hls-stylish-haskell-plugin ^>= 1.0
    cpp-options: -DstylishHaskell
```
