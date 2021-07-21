From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] override ap-normalize version with 0.1.0.1
Date: Wed, 21 Jul 2021 15:01:22 +0000
Message-ID: <130946.rc674055984@nixpkgs.nixlore.dev>
In-Reply-To: <130946.patch.1ca8541be332@nixpkgs.nixlore.dev>
References: <130946@nixpkgs.nixlore.dev> <130946.patch.1ca8541be332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130946#discussion_r674055984
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -47,5 +47,7 @@ self: super: {
>    # Generated with:
>    # nix-shell -I nixpkgs=$PWD -p cabal-install -p cabal2nix --run 'cabal update; cabal2nix cabal://arion-compose > pkgs/applications/virtualization/arion/arion-compose.nix'
>    arion-compose = self.callPackage ../../applications/virtualization/arion/arion-compose.nix {};
> +  # cabal2nix --revision <rev> https://gitlab.com/lysxia/ap-normalize.git

Rather use the following for generating the package which gets around the use of fetchgit (which is slow) and uses the sdist so we are closer to the hackage package.

```suggestion
  # cabal2nix cabal://ap-normalize-$version
```
