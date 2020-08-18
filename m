From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sopel: 7.0.5 -> 7.0.6
Date: Tue, 18 Aug 2020 18:19:13 +0000
Message-ID: <95689.rc472392761@nixpkgs.nixlore.dev>
In-Reply-To: <95689.rc472388793@nixpkgs.nixlore.dev>
References: <95689@nixpkgs.nixlore.dev> <95689.rc472388793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95689#discussion_r472392761
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mocket/default.nix b/pkgs/development/python-modules/mocket/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    decorator
> +    python_magic
> +    urllib3
> +    six
> +  ] ++ lib.optionals (isPy27) [ six ];
> +
> +  # Pypi has no runtests.py, github has no requirements.txt. No way to test, no way to install.
> +  doCheck = false;

generally a `tox.ini` or the `test_requires` section of setup.py will mention what is needed.

However, this does a non-standard construction. Needs `xxhash` `aiohttp` and `async-timeout`
https://github.com/mindflayer/python-mocket/blob/fb24872ae2a530dad0e645e3e9c39dcea29e999d/runtests.py#L22
