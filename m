From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.cfn-lint: fix importlib-resources version bounds
Date: Fri, 11 Sep 2020 23:20:49 +0000
Message-ID: <97762.rc487330105@nixpkgs.nixlore.dev>
In-Reply-To: <97762.patch.25d2cc27b354@nixpkgs.nixlore.dev>
References: <97762@nixpkgs.nixlore.dev> <97762.patch.25d2cc27b354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97762#discussion_r487330105
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
> @@ -36,7 +40,9 @@ buildPythonPackage rec {
>      setuptools
>      junit-xml
>      networkx
> -  ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata importlib-resources ];
> +  ]
> +  ++ #lib.optionals (pythonOlder "3.8")

Why disable the optionals?
