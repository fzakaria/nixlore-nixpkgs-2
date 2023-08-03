From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Thu, 03 Aug 2023 03:28:11 +0000
Message-ID: <245509.rc1282602060@nixpkgs.nixlore.dev>
In-Reply-To: <245509.rc1281942229@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.rc1281942229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1282602060
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
> @@ -37,7 +37,7 @@ buildPythonPackage rec {
>      export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
>  
>      # install "." instead of "*.whl"
> -    ${python.pythonForBuild.pkgs.bootstrapped-pip}/bin/pip install . --no-index --no-warn-script-location --prefix="$out" --no-cache
> +    ${python.pythonForBuild.pkgs.pip}/bin/pip install . --no-index --no-warn-script-location --prefix="$out" --no-cache

Good idea, it seems to work!
