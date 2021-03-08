From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-sanic: 1.6.2 -> 1.7.0
Date: Mon, 08 Mar 2021 20:27:36 +0000
Message-ID: <114604.rc589725316@nixpkgs.nixlore.dev>
In-Reply-To: <114604.rc584205514@nixpkgs.nixlore.dev>
References: <114604@nixpkgs.nixlore.dev> <114604.rc584205514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114604#discussion_r589725316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-sanic/default.nix b/pkgs/development/python-modules/pytest-sanic/default.nix
> @@ -1,28 +1,33 @@
> [...]
>      aiohttp
>      async_generator
> +    httpx
> +    pytest
> +    websockets
>    ];
>  
>    # circular dependency on sanic

I just catched a strange bug with a similar case. This only works if sanic is a test dependency in both packages and not a hard dependency. If it is not the package is not correctly installed and we end up with a mostly empty package in nix.
