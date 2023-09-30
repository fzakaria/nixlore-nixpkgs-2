From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.typerep-map: Fix build
Date: Sat, 30 Sep 2023 21:19:25 +0000
Message-ID: <258206.rc1342009882@nixpkgs.nixlore.dev>
In-Reply-To: <258206.patch.8e7c07d65aff@nixpkgs.nixlore.dev>
References: <258206@nixpkgs.nixlore.dev> <258206.patch.8e7c07d65aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258206#discussion_r1342009882
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -306619,7 +306619,6 @@ self: {
>         description = "Efficient implementation of a dependent map with types as keys";
>         license = lib.licenses.mpl20;
>         hydraPlatforms = lib.platforms.none;

In practice, you also need to remove the `hydraPlatforms = none` line, since this line prevents Hydra from building this package!

```suggestion
```
