From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 10:02:10 +0000
Message-ID: <243619.rc1544314022@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1296645569@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1296645569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1544314022
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -302,18 +322,20 @@ stdenv.mkDerivation (rec {
>        done
>    '';
>  
> +  # We don't pass --host because ./configure gets confused when we do

This is quite a tricky issue to explain, so I'll elaborate the comment with a slightly better explanation followed by a link to the relevant GHC wiki page.
