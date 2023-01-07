From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgsi686Linux.haskellPackages.tasty:_pull_missi?= =?utf-8?q?ng_unbounded-delays_pa=E2=80=A6?=
Date: Sat, 07 Jan 2023 20:29:13 +0000
Message-ID: <209543.rc1064043913@nixpkgs.nixlore.dev>
In-Reply-To: <209543.patch.6d724cfb0a2d@nixpkgs.nixlore.dev>
References: <209543@nixpkgs.nixlore.dev> <209543.patch.6d724cfb0a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209543#discussion_r1064043913
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -359,6 +359,13 @@ self: super: builtins.intersectAttrs super {
>      preCheck = ''export PATH="$PWD/dist/build/ghcide:$PATH"'';
>    }) super.ghcide;
>  
> +  # At least on 1.3.4 version on 32-bit architectures tasty requires
> +  # unbounded-delays via .cabal file conditions. Let's pull it in
> +  # unconditionally.
> +  tasty = overrideCabal (drv: {
> +    libraryHaskellDepends = (drv.libraryHaskellDepends or []) ++ [ self.unbounded-delays ];

This doesn't really improve CI to do it unconditionally.

```suggestion
    libraryHaskellDepends = (drv.libraryHaskellDepends or []) ++ lib.optionals stdenv.hostPlatform.is32bit [ self.unbounded-delays ];
```

or I guess

```suggestion
    libraryHaskellDepends = (drv.libraryHaskellDepends or []) ++ lib.optional (!(stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.x86_64)) [ self.unbounded-delays ];
```
