From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gay: fix build
Date: Mon, 25 Apr 2022 02:59:05 +0000
Message-ID: <170062.rc857228273@nixpkgs.nixlore.dev>
In-Reply-To: <170062.rc857154529@nixpkgs.nixlore.dev>
References: <170062@nixpkgs.nixlore.dev> <170062.rc857154529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170062#discussion_r857228273
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -13,6 +13,12 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "sha256-vouEFybcz27bcw/CpAGjFY8NYWQC+V0IE7h1a8XufZ0=";
>    };
>  
> +  preBuild = ''

I find the better way to solve this (i.e. without _weirdly_ removing directories).
But the problem was gay's setup.py does not exclude docker/ and preview/ directory 
so setuptools *thinks* they are one of python packages despite the actual fact it's not.
