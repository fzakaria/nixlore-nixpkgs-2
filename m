From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.syrupy: 3.0.6 -> 4.0.1
Date: Tue, 21 Feb 2023 07:38:11 +0000
Message-ID: <217405.rc1112663205@nixpkgs.nixlore.dev>
In-Reply-To: <217405@nixpkgs.nixlore.dev>
References: <217405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217405#discussion_r1112663205
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
> @@ -1,22 +1,25 @@
> [...]
> +  disabled = pythonOlder "3.8.1";
> +
>    src = fetchFromGitHub {
>      owner = "tophat";
>      repo = "syrupy";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-8DdPgah1cWVY9YZT78otlAv7X00iwxfi+Fkn3OmLgeM=";
> +    hash = "sha256-78gVNu+VrhtApDEpMlYeZIrUVbrEniHUXSYL+8UxgJY=";

The hash seems to be for 4.0.0.

```bash
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/fab/.cache/nixpkgs-review/pr-217405/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/hf6cf96z17l59a76nirmj3vca86gknpx-source.drv':
         specified: sha256-78gVNu+VrhtApDEpMlYeZIrUVbrEniHUXSYL+8UxgJY=
            got:    sha256-BL1Z1hPMwU1duAZb3ZTWWKS/XGv8RJ6/4YoBhktd5NE=
```
