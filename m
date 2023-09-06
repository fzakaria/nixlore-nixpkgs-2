From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-boto3-cognito-idp: init at 1.28.36
Date: Wed, 06 Sep 2023 09:55:00 +0000
Message-ID: <253315.rc1317040998@nixpkgs.nixlore.dev>
In-Reply-To: <253315.rc1316384304@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev> <253315.rc1316384304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315#discussion_r1317040998
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      '';
> +
> +      installPhase = ''
> +        cp -r output/mypy_boto3_${toUnderscore serviceName}_package/. $out
> +      '';
> +    };
> +
> +  buildMypyBoto3Package = serviceName: version:

Do you think that it would be better just to buildPythonPackage from PyPI wheel? I think it could be also a nice option.
