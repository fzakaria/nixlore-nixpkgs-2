From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: Add update script
Date: Tue, 17 Nov 2020 19:31:02 +0000
Message-ID: <104072.rc525431535@nixpkgs.nixlore.dev>
In-Reply-To: <104072.patch.de6eb0eb00d8@nixpkgs.nixlore.dev>
References: <104072@nixpkgs.nixlore.dev> <104072.patch.de6eb0eb00d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104072#discussion_r525431535
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -38,10 +31,51 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        update-source-version ${pname} "$latestTag" --version-key=version --print-changes
> +        nixpkgs="$(git rev-parse --show-toplevel)"
> +        default_nix="$nixpkgs/pkgs/tools/misc/bat/default.nix"
> +        dummy_cargo="19vhhxfyx3nrngcs6dvwldnk9h4lvs7xjkb31aj1y0pyawz882h9"
> +        old_cargo=$(grep '^\s*cargoSha256 = ' pkgs/tools/misc/bat/default.nix | awk -F= '{print $2}' | tr -d '" ;')
> +        sed -i "s|$old_cargo|$dummy_cargo|g" "$default_nix"
> +        new_cargo=$(nix-build -A bat 2>&1 | grep sha256 | grep got | awk -F: '{print $3}')
> +        sed -i "s|$dummy_cargo|$new_cargo|g" "$default_nix"

[nix-update](https://github.com/Mic92/nix-update/) can also handle this with less code. It knows about github releases and `cargoSha256`
