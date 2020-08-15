From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Sat, 15 Aug 2020 21:28:06 +0000
Message-ID: <94537.rc471035643@nixpkgs.nixlore.dev>
In-Reply-To: <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev> <94537.patch.f64d98c7d63d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#discussion_r471035643
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspread/default.nix b/pkgs/development/python-modules/pyspread/default.nix
> @@ -1,56 +1,67 @@
> [...]
> -, pygtk
> +{ lib
> +, pythonFull
> +, pyspread-unwrapped
>  , makeDesktopItem
> +, extraPythonDependencies ? []
> +# Former version: [ matplotlib pycairo python-gnupg xlrd xlwt pyenchant basemap ]
> +# requirements.txt optional: [ matplotlib pyenchant pip ]

generally people just add this to their environment:
```
python3.withPackages(ps: with ps; [
  pyspread
  matplotlib
```suggestion
```
  pyenchant
  pip
])
```
