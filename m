From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 12 May 2021 16:47:58 +0000
Message-ID: <122687.rc631221253@nixpkgs.nixlore.dev>
In-Reply-To: <122687.rc631209846@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev> <122687.rc631209846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r631221253
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -54,16 +54,30 @@ buildPythonPackage rec {
> [...]
> +    # long-standing joblib issue (https://github.com/joblib/joblib/issues/563).
> +    # See also: https://github.com/scikit-learn/scikit-learn/issues/17582
> +    "test_estimators[NuSVC()-check_estimators_fit_returns_self(readonly_memmap=True)]"
> +  ];
>  
>    LC_ALL="en_US.UTF-8";
>  
>    doCheck = !stdenv.isAarch64;

Yes, that's fine with me.
