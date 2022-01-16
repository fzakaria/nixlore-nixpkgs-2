From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bootstrapped-build: to replace pip
Date: Sun, 16 Jan 2022 23:45:52 +0000
Message-ID: <105714.rc785553460@nixpkgs.nixlore.dev>
In-Reply-To: <105714.patch.f77e33af39d8@nixpkgs.nixlore.dev>
References: <105714@nixpkgs.nixlore.dev> <105714.patch.f77e33af39d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105714#discussion_r785553460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrapped-build/default.nix b/pkgs/development/python-modules/bootstrapped-build/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    mv build* build
> +    for folder in ./*; do
> +        echo $folder
> +        export PYTHONPATH="$(pwd)/$folder:$PYTHONPATH"
> +    done;
> +    export PYTHONPATH="$(pwd)/installer/src:$(pwd)/wheel/src:$(pwd)/build/src:$(pwd)/setuptools/pkg_resources:$PYTHONPATH"
> +
> +  '';

```suggestion
    export PYTHONPATH="$(pwd)/installer/src:$(pwd)/wheel/src:$(pwd)/build/src:$(pwd)/setuptools/pkg_resources:$PYTHONPATH"
  '';
```
