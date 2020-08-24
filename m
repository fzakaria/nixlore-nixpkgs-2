From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: init at 0.15.5.0
Date: Mon, 24 Aug 2020 18:40:00 +0000
Message-ID: <96151.rc475818946@nixpkgs.nixlore.dev>
In-Reply-To: <96151.rc475749949@nixpkgs.nixlore.dev>
References: <96151@nixpkgs.nixlore.dev> <96151.rc475749949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96151#discussion_r475818946
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  disabledTestsExpression = lib.concatMapStringsSep " and " (s: "not " + s) disabledTests;
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    python -m pytest -k "${disabledTestsExpression}"
> +  '';

Ok, but i should instantiate and activate venv anyway, because tests require it. Actually everything should work after substituting these lines with `pytestCheckHook` as it runs `preCheck` hook during its `checkPhase` https://github.com/NixOS/nixpkgs/blob/29062cec8d214013a8e1f944d16e32c36294e0d0/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh#L29-L31 but something is wrong and hook is not executed
