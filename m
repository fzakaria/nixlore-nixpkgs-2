From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dill: 0.3.5.1 -> 0.3.6
Date: Sat, 12 Nov 2022 22:09:17 +0000
Message-ID: <198883.rc1020811854@nixpkgs.nixlore.dev>
In-Reply-To: <198883.rc1016523796@nixpkgs.nixlore.dev>
References: <198883@nixpkgs.nixlore.dev> <198883.rc1016523796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198883#discussion_r1020811854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
> @@ -1,48 +1,38 @@
> [...]
> -    "test_method_decorator"
> -    "test_the_rest"
> -    # test exception catching needs updating, can probably be removed with next update
> -    "test_recursive_function"
> -  ];
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python.interpreter} dill/tests/__main__.py

Then we must disable all tests. Lets see how that goes.
