From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Thu, 03 Aug 2023 11:29:49 +0000
Message-ID: <245509.rc1283065380@nixpkgs.nixlore.dev>
In-Reply-To: <245509.patch.dab872b5930b@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.patch.dab872b5930b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1283065380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
> @@ -37,11 +37,12 @@ buildPythonPackage rec {
> [...]
>      # install "." instead of "*.whl"
> -    ${python.pythonForBuild.pkgs.bootstrapped-pip}/bin/pip install . --no-index --no-warn-script-location --prefix="$out" --no-cache
> +    pip install . --no-index --no-warn-script-location --prefix="$out" --no-cache
>    '';
>  
>    nativeBuildInputs = [
>      pari
> +    python.pythonForBuild.pkgs.pip

Naive question: Just adding pip is not splicing correctly?
