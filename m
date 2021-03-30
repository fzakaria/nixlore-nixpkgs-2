From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysonos: fix broken checkPhase
Date: Tue, 30 Mar 2021 18:00:42 +0000
Message-ID: <118027.rc604318331@nixpkgs.nixlore.dev>
In-Reply-To: <118027.rc604054249@nixpkgs.nixlore.dev>
References: <118027@nixpkgs.nixlore.dev> <118027.rc604054249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118027#discussion_r604318331
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonos/default.nix b/pkgs/development/python-modules/pysonos/default.nix
> @@ -26,17 +26,17 @@ buildPythonPackage rec {
> [...]
>      requests-mock
>    ];
>  
> -  checkPhase = ''
> -    pytest --deselect=tests/test_discovery.py::TestDiscover::test_discover
> -  '';
> +  disabledTests = [
> +    "test_desc_from_uri" # disabled broken test

I'm not sure what's interfering with the test here. There is no existing upstream issue. The failing test should have nothing to do with network access, as it seems to only test a URI parsing code there.
