From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Fri, 19 Mar 2021 06:32:21 +0000
Message-ID: <116496.rc597435834@nixpkgs.nixlore.dev>
In-Reply-To: <116496.patch.c2cb457ebf80@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev> <116496.patch.c2cb457ebf80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#discussion_r597435834
X-GitHub-Login: jonringer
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

do you mind adding a comment as to why darwin is skipped for tests?
