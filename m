From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hnix: unbreak
Date: Fri, 14 May 2021 10:59:55 +0000
Message-ID: <122706.c841173134@nixpkgs.nixlore.dev>
In-Reply-To: <122706@nixpkgs.nixlore.dev>
References: <122706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122706#issuecomment-841173134
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The core problem is propagation which is required for haskellPackages. If we override a package which is not just a leaf package to use a different version of a package from what we use in our “blessed” package set then it is possible that propagation causes two different version of the same package appear in the dependency tree of a package.

This is something cabal / GHC doesn't deal with well, so we try to avoid it. In fact the builder we use forbids it:

<https://github.com/NixOS/nixpkgs/blob/65a9923bbb94e4da656eb63f88f3a378be232e02/pkgs/development/haskell-modules/generic-builder.nix#L427-L432>
