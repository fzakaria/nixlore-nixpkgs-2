From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mocket: Resolve test failures
Date: Mon, 20 Feb 2023 23:08:30 +0000
Message-ID: <216511.rc1112383918@nixpkgs.nixlore.dev>
In-Reply-To: <216511.patch.58fd39a48707@nixpkgs.nixlore.dev>
References: <216511@nixpkgs.nixlore.dev> <216511.patch.58fd39a48707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216511#discussion_r1112383918
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoip2/default.nix b/pkgs/development/python-modules/geoip2/default.nix
> @@ -30,6 +30,8 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = lib.optional (pythonAtLeast "3.11") "TestAsyncClient";

For me there was also a failure on Python 3.10, see https://github.com/NixOS/nixpkgs/pull/217295/commits/e2be01564248989a4dd2192f8410b3e62fd80f9b
