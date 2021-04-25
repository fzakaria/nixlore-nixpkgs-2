From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.8.0 -> 4.9.0
Date: Sun, 25 Apr 2021 09:15:06 +0000
Message-ID: <120533.rc619781507@nixpkgs.nixlore.dev>
In-Reply-To: <120533.patch.53657d7d25e4@nixpkgs.nixlore.dev>
References: <120533@nixpkgs.nixlore.dev> <120533.patch.53657d7d25e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120533#discussion_r619781507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/plugins.nix b/pkgs/applications/misc/cura/plugins.nix
> @@ -34,18 +34,28 @@ let
> [...]
> -        substituteInPlace RawMouse/config.json --replace \
> -          /usr/local/lib/libspnav.so ${libspnav}/lib/libspnav.so
> +        jq 'del(.devices) | .libspnav="${libspnav}/lib/libspnav.so"' \
> +          <RawMouse/config.json >RawMouse/config.json.new
> +        mv RawMouse/config.json.new RawMouse/config.json
> +
> +        # remove prebuilt binaries
> +        rm -rf RawMouse/hidapi

```suggestion
        rm -r RawMouse/hidapi
```
