From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysonos: fix broken checkPhase
Date: Tue, 30 Mar 2021 09:06:21 +0000
Message-ID: <118027.rc603917803@nixpkgs.nixlore.dev>
In-Reply-To: <118027.patch.aae2d4cfa912@nixpkgs.nixlore.dev>
References: <118027@nixpkgs.nixlore.dev> <118027.patch.aae2d4cfa912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118027#discussion_r603917803
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonos/default.nix b/pkgs/development/python-modules/pysonos/default.nix
> @@ -29,14 +29,14 @@ buildPythonPackage rec {
> [...]
>      requests-mock
>    ];
>  
> -  checkPhase = ''
> -    pytest --deselect=tests/test_discovery.py::TestDiscover::test_discover
> -  '';
> +  disabledTests = [
> +    "test_desc_from_uri"

Add a comment, why this test is deselected and cannot work for us.
