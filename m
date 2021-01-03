From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonix: 0.1.6 -> 0.1.7, fix python module
Date: Sun, 03 Jan 2021 08:56:44 +0000
Message-ID: <108259.rc550977041@nixpkgs.nixlore.dev>
In-Reply-To: <108259.rc550964799@nixpkgs.nixlore.dev>
References: <108259@nixpkgs.nixlore.dev> <108259.rc550964799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108259#discussion_r550977041
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonix/default.nix b/pkgs/development/python-modules/pythonix/default.nix
> @@ -18,6 +18,13 @@ buildPythonPackage rec {
>  
>    buildInputs = [ nix boost ];
>  
> +  postInstall = ''
> +    # XXX why does pythonImportsCheck not set this?
> +    export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH

May want to create a `pyproject.toml` for the project that uses `mesonpep517` as build backend. Then the backend will use meson to build a wheel and we install the wheel using pip.
https://github.com/FRidh/mesonpep517examples
