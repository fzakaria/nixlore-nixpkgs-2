From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantalaimon: fix build
Date: Mon, 15 Jun 2020 21:12:08 +0000
Message-ID: <89694.rc440449876@nixpkgs.nixlore.dev>
In-Reply-To: <89694.r430997219@nixpkgs.nixlore.dev>
References: <89694@nixpkgs.nixlore.dev> <89694.r430997219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89694#discussion_r440449876
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/janus/default.nix b/pkgs/development/python-modules/janus/default.nix
> @@ -11,7 +11,10 @@ buildPythonPackage rec {
>  
>    disabled = pythonOlder "3.6";
>  
> -  checkInputs = [ pytest ];
> +  checkInputs = [ pytest pytest-asyncio ];
> +
> +  # some tests fail https://github.com/aio-libs/janus/issues/261
> +  doCheck = false;

Why not deselect the specific ones?
