From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc946: init at 9.4.6
Date: Sat, 09 Sep 2023 09:10:03 +0000
Message-ID: <254129.rc1320521815@nixpkgs.nixlore.dev>
In-Reply-To: <254129.patch.eb3e0ac8459c@nixpkgs.nixlore.dev>
References: <254129@nixpkgs.nixlore.dev> <254129.patch.eb3e0ac8459c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254129#discussion_r1320521815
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

Thanks for backporting this!

It looks like you're getting an eval error in ofborg on darwin.

My guess is that you at least need to add the following line from the above 9.4.5:

```suggestion
          packages.ghc8107Binary;
      # Need to use apple's patched xattr until
      # https://github.com/xattr/xattr/issues/44 and
      # https://github.com/xattr/xattr/issues/55 are solved.
      inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
```

And possibly the two lines about LLVM as well.
