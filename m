From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Thu, 03 Aug 2023 12:09:11 +0000
Message-ID: <245509.rc1283110728@nixpkgs.nixlore.dev>
In-Reply-To: <245509.rc1283065380@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.rc1283065380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1283110728
X-GitHub-Login: tjni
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

You probably know more about this than I do. I don't yet know how the splicing is implemented, and I was not able to build up to `cypari2` with the cross build command I used. For now I left this as-is and only tested building cypari2 non-cross to limit the risk, but this is something I'd like to look into when I have time.
