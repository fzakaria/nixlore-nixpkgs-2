From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Wed, 22 Feb 2023 06:08:19 +0000
Message-ID: <217517.rc1113874767@nixpkgs.nixlore.dev>
In-Reply-To: <217517.rc1113798595@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.rc1113798595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1113874767
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pytest
> +    pytest-mock
> +    R
> +  ];
> +
> +  checkPhase = ''
> +    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${pkgs.R}/lib/R/lib
> +    pytest

> `pytestCheckHook` does not pass `LD_LIBRARY_PATH` to `pytest`.

Are you sure?
Anyway, we shouldn't have to set `LD_LIBRARY_PATH`. Maybe we should hardcode the path to those libraries using a patch.
