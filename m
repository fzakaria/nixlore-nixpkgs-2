From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: Add update script
Date: Tue, 17 Nov 2020 19:29:43 +0000
Message-ID: <104072.rc525430748@nixpkgs.nixlore.dev>
In-Reply-To: <104072.rc525422757@nixpkgs.nixlore.dev>
References: <104072@nixpkgs.nixlore.dev> <104072.rc525422757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104072#discussion_r525430748
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -38,10 +31,51 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ${pname}" | tr -d '"')"
> +      latestTag="$(git -c 'versionsort.suffix=-' ls-remote --exit-code --refs --sort='version:refname' --tags git@github.com:sharkdp/bat.git '*' | tail --lines=1 | cut --delimiter='/' --fields=3 | sed 's|^v||g')"
> +
> +      if [ ! "$oldVersion" = "$latestTag" ]; then
> +        update-source-version ${pname} "$latestTag" --version-key=version --print-changes
> +        nixpkgs="$(git rev-parse --show-toplevel)"
> +        default_nix="$nixpkgs/pkgs/tools/misc/bat/default.nix"
> +        dummy_cargo="19vhhxfyx3nrngcs6dvwldnk9h4lvs7xjkb31aj1y0pyawz882h9"

In fact, the "dummy cargo" hash right now looks to be the current hash, meaning as written this won't work if the machine doing the updating has already built this derivation.
