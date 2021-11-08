From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{901,921,HEAD}: fix aarch64-darwin build
Date: Mon, 08 Nov 2021 22:40:15 +0000
Message-ID: <145128.rc745148693@nixpkgs.nixlore.dev>
In-Reply-To: <145128.patch.044e86024237@nixpkgs.nixlore.dev>
References: <145128@nixpkgs.nixlore.dev> <145128.patch.044e86024237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145128#discussion_r745148693
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.1.nix b/pkgs/development/compilers/ghc/9.2.1.nix
> @@ -242,12 +247,10 @@ stdenv.mkDerivation (rec {
> [...]
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    autoSignDarwinBinariesHook
>    ] ++ lib.optionals enableDocs [
>      sphinx
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    # TODO(@sternenseemann): backport addition of XATTR env var like
> -    # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/6447
> -    xattr

See above.
