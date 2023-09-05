From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-boto3-cognito-idp: init at 1.28.36
Date: Tue, 05 Sep 2023 20:41:07 +0000
Message-ID: <253315.rc1316384895@nixpkgs.nixlore.dev>
In-Reply-To: <253315.patch.bec2e724cd2d@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev> <253315.patch.bec2e724cd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315#discussion_r1316384895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  toUnderscore = str: builtins.replaceStrings [ "-" ] [ "_" ] str;
> +  buildMypyBoto3Source = serviceName: version:
> +    stdenv.mkDerivation {
> +      pname = "mypy-boto3-${serviceName}-src";
> +      inherit version;
> +
> +      nativeBuildInputs = [ (mypy-boto3-builder.override { offline = true; }) ];
> +      phases = [ "buildPhase" "installPhase" ];

phases should never be set in packages.
