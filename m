From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pysonos: fix broken checkPhase
Date: Tue, 30 Mar 2021 18:30:57 +0000
Message-ID: <118027.rc604338484@nixpkgs.nixlore.dev>
In-Reply-To: <118027.rc604054249@nixpkgs.nixlore.dev>
References: <118027@nixpkgs.nixlore.dev> <118027.rc604054249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118027#discussion_r604338484
X-GitHub-Login: mweinelt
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

We get the default return value here, because nothing could be found. Something about an account, something about musicservice. This could be network related with graceful fallback.

https://github.com/amelchio/pysonos/blob/ec14789b339450cbd341d7f9dbbfa8a3af6df8ae/pysonos/music_services/music_service.py#L870
