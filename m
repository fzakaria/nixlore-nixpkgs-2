From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: mkSkeletonFromList: improve readability
Date: Sat, 05 Nov 2022 16:53:38 +0000
Message-ID: <180964.rc1014662032@nixpkgs.nixlore.dev>
In-Reply-To: <180964.patch.36a566b78fe4@nixpkgs.nixlore.dev>
References: <180964@nixpkgs.nixlore.dev> <180964.patch.36a566b78fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180964#discussion_r1014662032
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -407,27 +407,28 @@ rec {
> [...]
> +      # cpu-vendor-os
> +      else if elemAt l 1 == "apple" ||
> +              elem (elemAt l 2) [ "wasi" "redox" "mmixware" "ghcjs" "mingw32" ] ||
> +              hasPrefix "netbsd" (elemAt l 2) ||
> +              hasPrefix "genode" (elemAt l 2)
> +      then {
> +        cpu    = elemAt l 0;
> +        vendor = if elemAt l 2 == "ghcjs" then "unknown" else elemAt l 1;

```suggestion
        vendor = elemAt l 1;
```
The config in `lib/systems/examples.nix` is `js-unknown-ghcjs` so I think this is fine and the original is a silly copy paste thing from the line above.
