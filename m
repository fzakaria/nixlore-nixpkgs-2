From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: Add update script
Date: Tue, 17 Nov 2020 19:29:11 +0000
Message-ID: <104072.rc525430383@nixpkgs.nixlore.dev>
In-Reply-To: <104072.patch.de6eb0eb00d8@nixpkgs.nixlore.dev>
References: <104072@nixpkgs.nixlore.dev> <104072.patch.de6eb0eb00d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104072#discussion_r525430383
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -38,10 +31,51 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +      if [ ! "$oldVersion" = "$latestTag" ]; then
> +        update-source-version ${pname} "$latestTag" --version-key=version --print-changes
> +        nixpkgs="$(git rev-parse --show-toplevel)"
> +        default_nix="$nixpkgs/pkgs/tools/misc/bat/default.nix"
> +        dummy_cargo="19vhhxfyx3nrngcs6dvwldnk9h4lvs7xjkb31aj1y0pyawz882h9"
> +        old_cargo=$(grep '^\s*cargoSha256 = ' pkgs/tools/misc/bat/default.nix | awk -F= '{print $2}' | tr -d '" ;')
> +        sed -i "s|$old_cargo|$dummy_cargo|g" "$default_nix"

Surely we can do this with one sed command instead of trying to read the old cargo value out and then replacing it? The hash only shows up once in the file so it's not like we need to replace it multiple times.
