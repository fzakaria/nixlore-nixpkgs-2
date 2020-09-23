From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskell-language-server: Add aliases with ghc version
Date: Wed, 23 Sep 2020 00:34:47 +0000
Message-ID: <98504.c697053329@nixpkgs.nixlore.dev>
In-Reply-To: <98504@nixpkgs.nixlore.dev>
References: <98504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98504#issuecomment-697053329
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if people install just haskell-language-server and ghc from pkgs.haskellPackages, yeah, they are fine.

But imagine they have a project with a ghc 8.6.5 in one nix-shell, another one with 8.10.2 in the next but by default they have haskell-language-server with 8.8.4 installed. If people want to install hls globally but work with different ghcs in different projects they need the wrapper.

My next step is if we can maybe activate hydra-builds for haskell.packages.ghcxxx.haskell-language-server. Like we do with pandoc or stack. Then maybe users can install hls flexibly for all versions they need.
