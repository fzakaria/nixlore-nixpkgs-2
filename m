From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.httpx: 0.16.1 -> 0.17.0
Date: Mon, 01 Mar 2021 08:34:21 +0000
Message-ID: <114703.rc584525510@nixpkgs.nixlore.dev>
In-Reply-To: <114703.patch.928cec1a4ed4@nixpkgs.nixlore.dev>
References: <114703@nixpkgs.nixlore.dev> <114703.patch.928cec1a4ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114703#discussion_r584525510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-httpx/default.nix b/pkgs/development/python-modules/pytest-httpx/default.nix
> @@ -13,6 +13,11 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ httpx pytest ];
>  
> +  postPatch = ''
> +    # https://github.com/Colin-b/pytest_httpx/issues/35
> +    substituteInPlace setup.py --replace "httpx==0.16.*" "httpx>=0.16.*"

You should rather update to https://github.com/Colin-b/pytest_httpx/releases/tag/v0.11.0.
