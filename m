From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: add update script, 5.0-15260 -> 5.0-15445
Date: Tue, 23 Nov 2021 23:38:22 +0000
Message-ID: <146933.rc755587948@nixpkgs.nixlore.dev>
In-Reply-To: <146933.rc755566674@nixpkgs.nixlore.dev>
References: <146933@nixpkgs.nixlore.dev> <146933.rc755566674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146933#discussion_r755587948
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
> @@ -64,6 +64,17 @@ stdenv.mkDerivation rec {
> [...]
> +  #!/usr/bin/env nix-shell
> +  #!nix-shell -i bash -p curl jq common-updater-scripts
> +  set -eou pipefail
> +  json="$(curl -s https://dolphin-emu.org/update/latest/beta)"
> +  version="$(jq -r '.shortrev' <<< "$json")"
> +  rev="$(jq -r '.hash' <<< "$json")"
> +  update-source-version dolphin-emu-beta "$version" --rev="$rev"
> +  '';

Done.
