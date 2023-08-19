From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Jupyter extensions: make sure to run tests (as much as possible)
Date: Sat, 19 Aug 2023 01:27:21 +0000
Message-ID: <244492.rc1298983991@nixpkgs.nixlore.dev>
In-Reply-To: <244492.patch.3f69b1cbfaf1@nixpkgs.nixlore.dev>
References: <244492@nixpkgs.nixlore.dev> <244492.patch.3f69b1cbfaf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244492#discussion_r1298983991
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-contrib-nbextensions/default.nix b/pkgs/development/python-modules/jupyter-contrib-nbextensions/default.nix
> @@ -27,6 +29,20 @@ buildPythonPackage rec {
> [...]
> +
> +    # Requires to run jupyter which is not feasible here
> +    "tests/test_application.py"
> +  ];
> +
>    pythonImportsCheck = [ "jupyter_contrib_nbextensions" ];
>  
>    meta = with lib; {

Could you please add `broken = versionAtLeast notebook.version "7"`?
https://github.com/ipython-contrib/jupyter_contrib_nbextensions/issues/1647
