From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2022.Q2.2 -> 2022.Q3.3
Date: Sun, 31 Jul 2022 12:00:53 +0000
Message-ID: <181964.rc933975701@nixpkgs.nixlore.dev>
In-Reply-To: <181964.patch.72119420672a@nixpkgs.nixlore.dev>
References: <181964@nixpkgs.nixlore.dev> <181964.patch.72119420672a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181964#discussion_r933975701
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -93,8 +93,8 @@ in stdenv.mkDerivation rec {
>      version="$(curl -sL "https://api.github.com/repos/GPUOpen-Drivers/AMDVLK/releases?per_page=1" | jq '.[0].tag_name | split("-") | .[1]' --raw-output)"
>      sed -i "pkgs/development/libraries/amdvlk/default.nix" -e 's/version = "[^'"'"'"]*"/version = "'"$version"'"/'
>  
> -    setHash "$(nix-instantiate --eval -A lib.fakeSha256 | xargs echo)"
> -    hash="$(nix to-base64 $(nix-build -A amdvlk 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true))"
> +    setHash ""
> +    hash="$(nix hash to-base64 $(nix-build -A amdvlk 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true))"

Does this not need `--experimental-features nix-command` anymore?
