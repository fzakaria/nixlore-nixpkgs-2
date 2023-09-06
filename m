From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-boto3-cognito-idp: init at 1.28.36
Date: Wed, 06 Sep 2023 10:01:21 +0000
Message-ID: <253315.rc1317048396@nixpkgs.nixlore.dev>
In-Reply-To: <253315.rc1316384304@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev> <253315.rc1316384304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315#discussion_r1317048396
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

As a second thought, I think also that it is not ideal, as `mypy_boto3_builder` requires python >= 3.10 and stub packages require python >= 3.7. This way we basically cut the possibility of using these stub packages with python 3.7, 3.8, and 3.9, which is not ideal. Let me rework it
