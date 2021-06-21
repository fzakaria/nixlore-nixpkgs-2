From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cherrytree: 0.39.4 -> 0.99.37
Date: Mon, 21 Jun 2021 06:41:59 +0000
Message-ID: <126490.rc655112428@nixpkgs.nixlore.dev>
In-Reply-To: <126490.rc650610621@nixpkgs.nixlore.dev>
References: <126490@nixpkgs.nixlore.dev> <126490.rc650610621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126490#discussion_r655112428
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gspell/default.nix b/pkgs/development/libraries/gspell/default.nix
> @@ -23,18 +26,24 @@ stdenv.mkDerivation rec {
>      sha256 = "1pdb4gbjrs8mk6r0ipw5vxyvzav1wvkjq46kiq53r3nyznfpdfyw";
>    };
>  
> +  patches = [
> +    ./0001-Darwin-build-fix.patch

The original commit i looked at that fixed gspell (https://github.com/mjlbach/nixpkgs/commit/5cf11fc91af7effed5cb2ccb3d4cb9ffa0e100b3) didn't specify where the patch is from but it [seems to be from Homebrew, embedded in their build script](https://github.com/Homebrew/homebrew-core/blob/2a27fb86b08afc7ae6dff79cf64aafb8ecc93275/Formula/gspell.rb#L125-L149). I can try to fetchpatch their recipe & extract the patch in postFetch instead if you'd prefer that?
