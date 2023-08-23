From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Remove some unnecessary dependencies on setuptools, wheel, and poetry
Date: Wed, 23 Aug 2023 06:21:54 +0000
Message-ID: <250850.rc1302534026@nixpkgs.nixlore.dev>
In-Reply-To: <250850.rc1302512431@nixpkgs.nixlore.dev>
References: <250850@nixpkgs.nixlore.dev> <250850.rc1302512431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250850#discussion_r1302534026
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py17track/default.nix b/pkgs/development/python-modules/py17track/default.nix
> @@ -26,6 +27,26 @@ buildPythonPackage rec {
> [...]
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'attrs = ">=19.3,<21.0"' 'attrs = ">=19.3,<22.0"' \
> +      --replace 'async-timeout = "^3.0.1"' 'async-timeout = ">=3.0.1,<5.0.0"'
> +  '';

It works, and both `py17track` and `seventeentrack` (a fork from it) no longer need `async-timeout` also. I made the changes, and I'll kick off an ofborg build of those two again. Thank you for all your help reviewing.
