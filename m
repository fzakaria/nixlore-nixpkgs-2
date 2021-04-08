From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Thu, 08 Apr 2021 07:33:15 +0000
Message-ID: <116496.rc609399356@nixpkgs.nixlore.dev>
In-Reply-To: <116496.rc609154463@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev> <116496.rc609154463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#discussion_r609399356
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
> @@ -28,6 +29,8 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = lib.optionals stdenv.isDarwin [ "test_run_local_server" ];

you asked this above. I have not heard of this option. If you would like me to use it,  can you please provide a more specific usage example? Does it go into this derivation? It seems like special casing darwin builds as I did here is common in nixpkgs.
