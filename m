From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.requests: Unbreak
Date: Thu, 04 Mar 2021 09:28:32 +0000
Message-ID: <115048.rc587301731@nixpkgs.nixlore.dev>
In-Reply-To: <115048.rc587237809@nixpkgs.nixlore.dev>
References: <115048@nixpkgs.nixlore.dev> <115048.rc587237809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115048#discussion_r587301731
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -33,6 +33,9 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # AttributeError: 'KeywordMapping' object has no attribute 'get'
> +  doCheck = ! isPy27;

I know, but means that one of the dependencies (maybe pytest) is not compatible with Python 2.
