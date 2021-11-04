From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix unsafe concatenation of $LD_LIBRARY_PATH, round 2
Date: Thu, 04 Nov 2021 23:21:19 +0000
Message-ID: <144671.rc743268094@nixpkgs.nixlore.dev>
In-Reply-To: <144671.patch.e12f4db55640@nixpkgs.nixlore.dev>
References: <144671@nixpkgs.nixlore.dev> <144671.patch.e12f4db55640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144671#discussion_r743268094
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openbabel-bindings/default.nix b/pkgs/development/python-modules/openbabel-bindings/default.nix
> @@ -13,7 +13,7 @@ buildPythonPackage rec {
>    # some functionality to work (inparticular, pybel).
>    # see https://openbabel.org/docs/dev/Installation/install.html
>    BABEL_LIBDIR = "${openbabel}/lib/openbabel/3.1.0";
> -  LD_LIBRARY_PATH = "$LD_LIBRARY_PATH:${openbabel}/lib";
> +  LD_LIBRARY_PATH = "${openbabel}/lib";

(The previous version just put the literal unexpanded string `$LD_LIBRARY_PATH` into the `LD_LIBRARY_PATH` variable, which wasn’t useful.)

```console
$ nix-shell -A python3Packages.openbabel-bindings --run 'echo "$LD_LIBRARY_PATH"'
$LD_LIBRARY_PATH:/nix/store/hc33pncm3ggml00kay5h64fkivxnsdni-openbabel-3.1.1/lib
```
