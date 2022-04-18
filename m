From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bottleneck: unbreak package
Date: Mon, 18 Apr 2022 02:39:54 +0000
Message-ID: <169149.rc851846516@nixpkgs.nixlore.dev>
In-Reply-To: <169149.patch.6c86ec6de179@nixpkgs.nixlore.dev>
References: <169149@nixpkgs.nixlore.dev> <169149.patch.6c86ec6de179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169149#discussion_r851846516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bottleneck/default.nix b/pkgs/development/python-modules/bottleneck/default.nix
> @@ -21,8 +21,12 @@ buildPythonPackage rec {
>    '';
>  
>    checkInputs = [ pytest nose ];
> +  # test_make_c_files expect a missing test data file, therefore, the test fails.
>    checkPhase = ''
> -    py.test -p no:warnings $out/${python.sitePackages}
> +    py.test \

This is a good opportunity to switch this over to pytestCheckHook.
