From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-boto3-cognito-idp: init at 1.28.36
Date: Tue, 05 Sep 2023 20:39:57 +0000
Message-ID: <253315.rc1316383882@nixpkgs.nixlore.dev>
In-Reply-To: <253315.patch.8bb8ff4d5378@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev> <253315.patch.8bb8ff4d5378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315#discussion_r1316383882
X-GitHub-Login: SuperSandro2000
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

```suggestion
  inherit (callPackages ../development/python-modules/mypy-boto3 { })
```
