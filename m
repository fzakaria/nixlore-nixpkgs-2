From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Fri, 19 Mar 2021 15:01:07 +0000
Message-ID: <116496.rc597749855@nixpkgs.nixlore.dev>
In-Reply-To: <116496.rc597435342@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev> <116496.rc597435342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#discussion_r597749855
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
> @@ -28,6 +29,8 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  pytestFlagsArray = lib.optionals stdenv.isDarwin ["-k 'not test_run_local_server'"];

I added this to the google-auth-oauthlib commit.
