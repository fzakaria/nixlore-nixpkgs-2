From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scipy: disable failing tests on aarch64-darwin
Date: Thu, 07 Sep 2023 05:28:09 +0000
Message-ID: <253531.rc1318099285@nixpkgs.nixlore.dev>
In-Reply-To: <253531.rc1316844980@nixpkgs.nixlore.dev>
References: <253531@nixpkgs.nixlore.dev> <253531.rc1316844980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253531#discussion_r1318099285
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -107,7 +108,18 @@ in buildPythonPackage {
>  
>    __darwinAllowLocalNetworking = true;
>  
> -  nativeCheckInputs = [ nose pytest pytest-xdist ];
> +  nativeCheckInputs = [ nose pytest pytest-xdist pytestCheckHook ];

```suggestion
  nativeCheckInputs = [
    nose
    pytestCheckHook
    pytest-xdist
  ];
```
