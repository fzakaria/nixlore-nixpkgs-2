From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.httpx: 0.16.1 -> 0.17.0
Date: Mon, 01 Mar 2021 09:06:36 +0000
Message-ID: <114703.rc584544770@nixpkgs.nixlore.dev>
In-Reply-To: <114703.rc584525510@nixpkgs.nixlore.dev>
References: <114703@nixpkgs.nixlore.dev> <114703.rc584525510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114703#discussion_r584544770
X-GitHub-Login: fabaff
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

Oh, nice that they already providing an update.
