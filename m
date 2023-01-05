From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Thu, 05 Jan 2023 13:34:32 +0000
Message-ID: <209128.rc1062479105@nixpkgs.nixlore.dev>
In-Reply-To: <209128@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1062479105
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

This is a generated file and the change will be rolled back. The change needs to be made here: https://github.com/NixOS/cabal2nix/blob/master/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L243
