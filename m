From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.brotlicffi: fix for python < 3.6 the same way the upstream does
Date: Sat, 30 Oct 2021 21:27:09 +0000
Message-ID: <143758.rc739712362@nixpkgs.nixlore.dev>
In-Reply-To: <143758.rc739700651@nixpkgs.nixlore.dev>
References: <143758@nixpkgs.nixlore.dev> <143758.rc739700651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143758#discussion_r739712362
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
> @@ -24,7 +24,10 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      cffi
> -  ];
> +  ] ++ (if pythonOlder "3.4" then
> +    [ enum34 ]
> +  else
> +    []);

Thanks! Implemented
