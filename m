From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Tue, 01 Sep 2020 21:43:13 +0000
Message-ID: <95369.rc481448886@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc477571907@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc477571907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r481448886
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1236,10 +1235,11 @@ self: super: {
>  
>    # Upstream PR: https://github.com/bgamari/monoidal-containers/pull/62
>    # Bump these version bound
> -  monoidal-containers = appendPatch super.monoidal-containers (pkgs.fetchpatch {
> +  # For GHC 8.10 base constraint also needs relaxing.
> +  monoidal-containers = doJailbreak (appendPatch super.monoidal-containers (pkgs.fetchpatch {

When I enter `monoidal-containers = doJailbreak super.monoidal-containers;` into `configuration-ghc-8.10.x.nix`
`haskell.packages.ghc8101.monoidal-containers` builds.
