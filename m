From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC unusable on darwin when linking against `-libc++`
Date: Mon, 13 May 2024 08:49:03 +0000
Message-ID: <149937.c2107002133@nixpkgs.nixlore.dev>
In-Reply-To: <149937@nixpkgs.nixlore.dev>
References: <149937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149937#issuecomment-2107002133
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> another haskell package broken by this is `tidal`.
> 
> i am using `haskell.packages.ghc94.ghcWithPackages (p: [p.tidal])`, would anyone happen to know how to apply the patch in this case? (if it still works against GHC 9.4.4)

I find that I just need to pin to older nixpkgs to make tidal work:
```
$ nix-shell -p "ghc.withPackages (a: [a.tidal])" \
    -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/heads/release-23.05.tar.gz \
    --run "ghci -ghci-script ~/.local/share/nvim/plugged/vim-tidal/Tidal.ghci"
```
