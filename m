From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 18:38:28 +0000
Message-ID: <170756.rc862385210@nixpkgs.nixlore.dev>
In-Reply-To: <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862385210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -138,13 +124,15 @@ buildPythonPackage rec {
>      find "$IBIS_TEST_DATA_DIRECTORY" -type f -exec chmod u+rw {} +
>  
>      # load data
> -    for backend in ${backendsString}; do
> -      python ci/datamgr.py "$backend" &
> +    for backend in ${lib.concatStringsSep " " backends}; do
> +      python ci/datamgr.py load "$backend"

Please use `${python.interpreter}` instead of python.
