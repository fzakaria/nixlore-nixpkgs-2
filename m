From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Thu, 08 Apr 2021 00:17:52 +0000
Message-ID: <116496.rc609154610@nixpkgs.nixlore.dev>
In-Reply-To: <116496.rc597435834@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev> <116496.rc597435834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#discussion_r609154610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
> @@ -40,7 +41,7 @@ buildPythonPackage rec {
>    ];
>  
>    # Don't run tests for Python 2.7
> -  doCheck = !isPy27;
> +  doCheck = !(isPy27 || stdenv.isDarwin);

Did you try ``__darwinAllowLocalNetworking = true;``?
