From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: pythonPackages.virtualenv: 16.7.9 -> 20.0.21 fix #66366
Date: Sat, 23 May 2020 07:43:38 +0000
Message-ID: <88613.rc429524082@nixpkgs.nixlore.dev>
In-Reply-To: <88613.patch.118667420dc3@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev> <88613.patch.118667420dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613#discussion_r429524082
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -1,25 +1,53 @@
> [...]
> -  # Tarball doesn't contain tests
> -  doCheck = false;
> +  # TODO: remove this once https://github.com/NixOS/nixpkgs/issues/81441 is solved
> +  postCheck = ''
> +    for pycache in $(find $out -name __pycache__) ; do
> +      rm -fr ''${pycache}
> +    done
> +  '';

no, because they are not in `bin`, but e.g. in `/nix/store/6qzmcll5y0naxng0sjx1vw6hmil94dlf-python3.8-virtualenv-20.0.21/lib/python3.8/site-packages/virtualenv/activation/bash/__pycache__`
