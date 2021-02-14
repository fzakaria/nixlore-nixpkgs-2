From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] various cleanups, pythonPackages.uproot3: 3.14.2 -> 3.14.4, pythonPackages.hstspreload: 2020.12.22 -> 2021.2.1, python39Packages.pandas: fix python 3.9
Date: Sun, 14 Feb 2021 20:11:30 +0000
Message-ID: <113098.rc575858274@nixpkgs.nixlore.dev>
In-Reply-To: <113098.rc575849940@nixpkgs.nixlore.dev>
References: <113098@nixpkgs.nixlore.dev> <113098.rc575849940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113098#discussion_r575858274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -54,7 +53,7 @@ buildPythonPackage rec {
>      xlwt
>    ];
>  
> -  checkInputs = [ pytestCheckHook glibcLocales moto hypothesis ];
> +  checkInputs = [ pytestCheckHook glibcLocales hypothesis ];

I assumed moto requires boto which does not work on 3.9 so I went this way. Tests compile fine but I can run a review to make sure no regressions are introduced. Looking at your PR nevertheless.
