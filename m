From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix GHC bootstrap in pkgsMusl and include patch for binutils/16177
Date: Wed, 25 Nov 2020 20:20:48 +0000
Message-ID: <103183.rc530623470@nixpkgs.nixlore.dev>
In-Reply-To: <103183.patch.15b3bc33064e@nixpkgs.nixlore.dev>
References: <103183@nixpkgs.nixlore.dev> <103183.patch.15b3bc33064e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103183#discussion_r530623470
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -38,8 +38,8 @@ stdenv.mkDerivation rec {
>        sha256 = "1p2h29qghql19ajk755xa0yxkn85slbds8m9n5196ris743vkp8w";
>      };
>      x86_64-linux = {
> -      url = "http://haskell.org/ghc/dist/${version}/ghc-${version}-x86_64-deb9-linux.tar.xz";
> -      sha256 = "1pqlx6rdjs2110g0y1i9f8x18lmdizibjqd15f5xahcz39hgaxdw";
> +      url = "http://haskell.org/ghc/dist/${version}/ghc-${version}-x86_64-fedora27-linux.tar.xz";

Please add a comment why we use this one, just to prevent that somebody changes it back to `deb9` to fix some other issue (perhaps also linking https://github.com/NixOS/nixpkgs/issues/85924).
