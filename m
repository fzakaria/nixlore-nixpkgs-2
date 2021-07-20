From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.19.7 -> 3.21.0
Date: Tue, 20 Jul 2021 21:55:54 +0000
Message-ID: <130849.rc673520284@nixpkgs.nixlore.dev>
In-Reply-To: <130849.patch.8f346862ce3b@nixpkgs.nixlore.dev>
References: <130849@nixpkgs.nixlore.dev> <130849.patch.8f346862ce3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130849#discussion_r673520284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -16,12 +16,15 @@ stdenv.mkDerivation rec {
> [...]
> 
>    src = fetchurl {
>      url = "${meta.homepage}files/v${lib.versions.majorMinor version}/cmake-${version}.tar.gz";
>      # compare with https://cmake.org/files/v${lib.versions.majorMinor version}/cmake-${version}-SHA-256.txt
> -    sha256 = "sha256-WKFfDVagr8zDzFNxI0/Oc/zGyPnb13XYmOUQuDF1WI4=";
> +    # Upstream posts a hex encoded sha256, but to compare it with the output of
> +    # Nix 2.4 you need to convert it to base64 format with
> +    # `echo <hex> | xxd -r -p | base64`

```suggestion
```
We don't need to comment this because it is common knowledge and you can also just use ``nix hash to-base64 <...>``.
