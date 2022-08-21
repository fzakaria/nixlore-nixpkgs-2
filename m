From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2022.Q2.2 -> 2022.Q3.3
Date: Sun, 21 Aug 2022 03:25:33 +0000
Message-ID: <181964.rc950780594@nixpkgs.nixlore.dev>
In-Reply-To: <181964.patch.72119420672a@nixpkgs.nixlore.dev>
References: <181964@nixpkgs.nixlore.dev> <181964.patch.72119420672a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181964#discussion_r950780594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -93,7 +93,7 @@ in stdenv.mkDerivation rec {
>      version="$(curl -sL "https://api.github.com/repos/GPUOpen-Drivers/AMDVLK/releases?per_page=1" | jq '.[0].tag_name | split("-") | .[1]' --raw-output)"
>      sed -i "pkgs/development/libraries/amdvlk/default.nix" -e 's/version = "[^'"'"'"]*"/version = "'"$version"'"/'
>  
> -    setHash "$(nix-instantiate --eval -A lib.fakeSha256 | xargs echo)"
> +    setHash ""

This seems like an error to me

```suggestion
    setHash "0000000000000000000000000000000000000000000000000000000000000000"
```
