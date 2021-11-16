From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polylith: 0.1.0-alpha9 -> 0.2.12-alpha
Date: Tue, 16 Nov 2021 18:04:07 +0000
Message-ID: <139463.rc750534392@nixpkgs.nixlore.dev>
In-Reply-To: <139463.patch.ebe6d6a4780f@nixpkgs.nixlore.dev>
References: <139463@nixpkgs.nixlore.dev> <139463.patch.ebe6d6a4780f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139463#discussion_r750534392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/polylith/default.nix b/pkgs/development/tools/misc/polylith/default.nix
> @@ -34,11 +40,22 @@ stdenv.mkDerivation rec {
> [...]
> +    #!nix-shell -i bash -p curl common-updater-scripts gnused jq nix
> +
> +    set -eu -o pipefail
> +
> +    latest_version=$(curl -s https://api.github.com/repos/polyfy/polylith/releases/latest | jq --raw-output .tag_name)
> +
> +    update-source-version polylith "$latest_version"
> +  '';

I think this can be replaced with https://github.com/NixOS/nixpkgs/blob/2e435a34d5bf50cda3883bdb07d6dd03f899b54c/pkgs/development/tools/cargo-flamegraph/default.nix#L30-L32
