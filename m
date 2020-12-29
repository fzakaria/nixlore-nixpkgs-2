From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcov: 1.14 -> 1.15
Date: Tue, 29 Dec 2020 13:19:08 +0000
Message-ID: <96495.rc549701771@nixpkgs.nixlore.dev>
In-Reply-To: <96495.rc549560115@nixpkgs.nixlore.dev>
References: <96495@nixpkgs.nixlore.dev> <96495.rc549560115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96495#discussion_r549701771
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/lcov/default.nix b/pkgs/development/tools/analysis/lcov/default.nix
> @@ -1,24 +1,16 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "lcov-1.14";
> -
> -  src = fetchurl {
> -    url = "mirror://sourceforge/ltp/${name}.tar.gz";
> -    sha256 = "06h7ixyznf6vz1qvksjgy5f3q2nw9akf6zx59npf0h3l32cmd68l";
> +  version = "v1.15";
> +  name = "lcov-${version}";

Why remove the package name? Or should it be changed?

Note: I tried removing the name, but that doesn't make nix very happy:

```sh
rick@nixos-asus:~/nixpkgs$ nix-build -A lcov
error: --- TypeError --------------------------------------------------------------------------------------------------- nix-build
derivation name missing
```
