From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] haskell.compiler.*: mark as unsupported on aarch64-darwin
Date: Wed, 01 Dec 2021 04:38:23 +0000
Message-ID: <147964.c983281950@nixpkgs.nixlore.dev>
In-Reply-To: <147964@nixpkgs.nixlore.dev>
References: <147964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147964#issuecomment-983281950
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build finished much quicker than I expected. Setting the `INSTALL_NAME_TOOL` to the wrapped version is sufficient to build `haskellPackages.ghcWithPackages (pkgs: [pkgs.th-compat])`. Here's the [actual patch as a gist](https://gist.github.com/thefloweringash/8c4e06651e44ca155c3d360f403e049e). Unfortunately the patch will break x86_64-darwin since there's no wrapper there and the unwrapped version isn't available in `${stdenv.cc}/bin`.

The best solution, I think, would be to upgrade cctools for automatic ad-hoc signatures and remove the strip and install_name_tool wrappers. For a more short term fix, we could ensure that install_name_tool is always at `${stdenv.cc}/bin/install_name_tool` and use that for ghc. (Or even worse, special case aarch64-darwin in ghc itself).
