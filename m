From: "dalpd" <dalpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.svgcairo: Add darwin-specific cpp flag back, re-organize patch locations
Date: Fri, 22 Oct 2021 12:20:17 +0000
Message-ID: <142492.rc734490194@nixpkgs.nixlore.dev>
In-Reply-To: <142492.rc734321726@nixpkgs.nixlore.dev>
References: <142492@nixpkgs.nixlore.dev> <142492.rc734321726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142492#discussion_r734490194
X-GitHub-Login: dalpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1273,22 +1273,21 @@ self: super: {
> [...]
> +    # `librsvg` version 2.51.0 renames a header and it recently got upgraded to 2.52.0 here:
> +    # > https://github.com/NixOS/nixpkgs/commit/08fcd73d9dc9a28aa901210b259d9bfb3c228018
> +    # which breaks the build, so we're putting a lower bound on 2.51.0 and renaming the
> +    # said header with a patch.
> +    (pkgs.fetchpatch {
> +      url = "https://github.com/dalpd/svgcairo/commit/d1e0d7ae04c1edca83d5b782e464524cdda6ae85.patch";
> +      sha256 = "1pq9ld9z67zsxj8vqjf82qwckcp69lvvnrjb7wsyb5jc6jaj3q0a";
> +    })

Yeah, sure; the way it currently is the bounds should be defined as:
``` 
pkgconfig-depends: librsvg-2.0 >= 2.16.0 && < 2.51.0
```
but that would break the build on nixpkgs so I'm opening a PR with the patch I used here and it's up to the maintainers if they want to upgrade.
