From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc946: init at 9.4.6
Date: Sat, 09 Sep 2023 09:11:26 +0000
Message-ID: <254129.rc1320522004@nixpkgs.nixlore.dev>
In-Reply-To: <254129.rc1320521815@nixpkgs.nixlore.dev>
References: <254129@nixpkgs.nixlore.dev> <254129.rc1320521815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254129#discussion_r1320522004
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -349,6 +351,22 @@ in {
> [...]
> +        if stdenv.hostPlatform.isAarch then
> +          # TODO(@sternenseemann): package bindist
> +          packages.ghc902
> +        # No suitable bindists for powerpc64le
> +        else if stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian then
> +          packages.ghc902
> +        else
> +          packages.ghc8107Binary;

Also, when doing backports, make sure you use the `git cherry-pick -x` command, so that the commit message for the cherry-pick links to the original commit.
