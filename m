From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Fri, 06 Jan 2023 14:30:55 +0000
Message-ID: <209128.rc1063480327@nixpkgs.nixlore.dev>
In-Reply-To: <209128.rc1062479105@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.rc1062479105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1063480327
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -8416,7 +8416,7 @@ self: {
>         libraryHaskellDepends = [ base bytestring unix ];
>         librarySystemDepends = [ fuse ];
>         preConfigure = ''
> -         sed -i -e "s@  Extra-Lib-Dirs:         /usr/local/lib@  Extra-Lib-Dirs:         ${fuse}/lib@" HFuse.cabal
> +         sed -i -e "s@  Extra-Lib-Dirs:         /usr/local/lib@  Extra-Lib-Dirs:         ${lib.getLib fuse}/lib@" HFuse.cabal

As soon as aa0d300cfdf196cb19d86a4aa7a33dc2434ff7ab propagates to `staging` via `master`, this shouldn't be any issue anymore.
