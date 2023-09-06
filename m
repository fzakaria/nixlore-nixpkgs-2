From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-boto3-cognito-idp: init at 1.28.36
Date: Wed, 06 Sep 2023 10:44:14 +0000
Message-ID: <253315.rc1317093919@nixpkgs.nixlore.dev>
In-Reply-To: <253315.rc1316383882@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev> <253315.rc1316383882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315#discussion_r1317093919
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6951,9 +6951,11 @@ self: super: with self; {
>  
>    mypy-boto3-builder = callPackage ../development/python-modules/mypy-boto3-builder { };
>  
> -  mypy-boto3-ebs = callPackage ../development/python-modules/mypy-boto3-ebs { };
> -
> -  mypy-boto3-s3 = callPackage ../development/python-modules/mypy-boto3-s3 { };
> +  inherit (callPackage ../development/python-modules/mypy-boto3 { })

It seems that `callPackages` is not imported in this scope, do you think it would be better if we would have it here, or `callPackage` will do?
