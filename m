From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell-language-server 9.4.2 GHC ABIs don't match!
Date: Sun, 06 Nov 2022 23:17:28 +0000
Message-ID: <199834.c1304922739@nixpkgs.nixlore.dev>
In-Reply-To: <199834@nixpkgs.nixlore.dev>
References: <199834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199834#issuecomment-1304922739
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be completely honest, this issue is still a bit confusing to me, because I thought that cabal dependencies are not added to the ghc-pkgs database. Nevertheless, it seems that this issue has to do with Cabal-syntax being a core-pkg on ghc 9.4 but an unnecessary override for Cabal-syntax slipped in there. I have manually fixed that in 
[4ef72e5](https://github.com/NixOS/nixpkgs/pull/199424/commits/4ef72e5d103e79b0c85235de19d009c73bdee99e), which sounds like a good idea anyway and hope, that it fixes this issue.
