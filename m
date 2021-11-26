From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pylama: 7.7.1 -> 8.0.6
Date: Fri, 26 Nov 2021 21:33:59 +0000
Message-ID: <147524.rc757699094@nixpkgs.nixlore.dev>
In-Reply-To: <147524.patch.93935c113d9a@nixpkgs.nixlore.dev>
References: <147524@nixpkgs.nixlore.dev> <147524.patch.93935c113d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147524#discussion_r757699094
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydocstyle/default.nix b/pkgs/development/python-modules/pydocstyle/default.nix
> @@ -1,33 +1,40 @@
> [...]
>  
> -  checkPhase = ''
> -    # test_integration.py installs packages via pip
> -    py.test --cache-clear -vv src/tests -k "not test_integration"
> -  '';
> +  disabledTestPaths = [
> +    "src/tests/test_integration.py"
> +  ];

Please leave a comment explaining why this test path is disabled.
