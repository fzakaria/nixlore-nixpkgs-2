From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.makePythonWriter: disable flake8 checks for Python 2
Date: Sun, 05 Dec 2021 00:05:02 +0000
Message-ID: <148403.rc762492479@nixpkgs.nixlore.dev>
In-Reply-To: <148403.patch.138c3b581627@nixpkgs.nixlore.dev>
References: <148403@nixpkgs.nixlore.dev> <148403.patch.138c3b581627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148403#discussion_r762492479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
> @@ -51,6 +52,8 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabled = !isPy3k;

Please use pythonOlder because only 3.6 and higher is supported.
