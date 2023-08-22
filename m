From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.astropy: fix build dependencies
Date: Tue, 22 Aug 2023 04:53:36 +0000
Message-ID: <250215.rc1300905912@nixpkgs.nixlore.dev>
In-Reply-To: <250215.rc1300901816@nixpkgs.nixlore.dev>
References: <250215@nixpkgs.nixlore.dev> <250215.rc1300901816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250215#discussion_r1300905912
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -32,14 +33,18 @@ buildPythonPackage {
>      hash = "sha256-9q4noHf46oSQPvp2x5C5hWFzQaAISw0hw5H3o/MyrCM=";
>    };
>  
> -  SETUPTOOLS_SCM_PRETEND_VERSION = version;

Thank you for checking with me. Yes, it should be. I verified that the wheel that's created has the version number as part of the `distinfo` directory name, and from what I have seen I think `setuptools-scm` does not need the pretend version when we fetch the source from PyPI. I think it's because that archive has a `PKG_INFO` file which it can use.
