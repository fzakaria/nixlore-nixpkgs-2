From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor creates invalid NIX_GHC_DOCDIR
Date: Thu, 16 Dec 2021 11:53:05 +0000
Message-ID: <150666.c995725944@nixpkgs.nixlore.dev>
In-Reply-To: <150666@nixpkgs.nixlore.dev>
References: <150666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150666#issuecomment-995725944
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_GHC_DOCDIR` is relatively inconsequential in the grand scheme of things, because it is only used by `ghc-paths`, not GHC itself. In principle this would probably point to the current GHC's documentation directory where in a Nix sense only the documentation of `base` etc. would be located, downstream packages likely expect all documentation there.

We could create such a directory using `buildEnv`, although I'm a bit worried it could be slow. `ghcWithHoogle` doesn't have such a directory, instead the hoogle db knows where the different packages' documentation is located (which is much neater).
