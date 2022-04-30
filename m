From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 18:40:49 +0000
Message-ID: <170756.rc862385428@nixpkgs.nixlore.dev>
In-Reply-To: <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.patch.95092c39941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862385428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -138,13 +124,15 @@ buildPythonPackage rec {
> [...]
> +    for backend in ${lib.concatStringsSep " " backends}; do
> +      python ci/datamgr.py load "$backend"
>      done
>  
> -    wait
> -  '' + lib.optionalString (lib.versionOlder version "3.0.0") ''
> -    export PYTEST_BACKENDS="${backendsString}"
> +    python -c 'import ibis; assert ibis.__version__ == "${version}"'

Why do we assert the version here? We are downloading from a tag above so I don't think we need this.
