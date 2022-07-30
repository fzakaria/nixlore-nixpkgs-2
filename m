From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-lsp-server: fix build
Date: Sat, 30 Jul 2022 21:20:28 +0000
Message-ID: <183862.rc933893927@nixpkgs.nixlore.dev>
In-Reply-To: <183862.rc933892592@nixpkgs.nixlore.dev>
References: <183862@nixpkgs.nixlore.dev> <183862.rc933892592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183862#discussion_r933893927
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
> @@ -75,19 +77,22 @@ buildPythonPackage rec {
> [...]
> +  ++ lib.optionals withYapf [ whatthepatch yapf ];
>  
>    checkInputs = [
>      flaky
>      matplotlib
>      numpy
>      pandas
> +    pytest-cov

(To be more clear: adjust the patch that removes the coverage arguments to patch `pyproject.toml` instead of `setup.cfg`.)
