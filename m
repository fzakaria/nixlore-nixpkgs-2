From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Sat, 11 Sep 2021 15:21:28 +0000
Message-ID: <137038.rc706625480@nixpkgs.nixlore.dev>
In-Reply-To: <137038.rc705070815@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev> <137038.rc705070815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#discussion_r706625480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -43,12 +52,41 @@ buildPythonPackage rec {
> [...]
>  
> -  # No tests in archive
> -  doCheck = false;
> +  # See the explanation above
> +  checkPhase = ''
> +    rm -r skimage
> +    export INSTALL_PATH=$out/${python.sitePackages}
> +    pytest $INSTALL_PATH \

> Could it be made when a runtime value is needed?

I don't understand your question. We can add arbitrary things to pytest.
