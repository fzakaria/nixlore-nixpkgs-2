From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.accuweather: init at 0.0.11
Date: Fri, 25 Sep 2020 04:36:17 +0000
Message-ID: <98644.rc494742273@nixpkgs.nixlore.dev>
In-Reply-To: <98644.patch.d98bd5d8d813@nixpkgs.nixlore.dev>
References: <98644@nixpkgs.nixlore.dev> <98644.patch.d98bd5d8d813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98644#discussion_r494742273
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accuweather/default.nix b/pkgs/development/python-modules/accuweather/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  buildInputs = [ pytestrunner ];
> +  propagatedBuildInputs = [ aiohttp ];
> +
> +  checkInputs = [ pytest pytestcov pytest-asyncio ];
> +  checkPhase = ''
> +    ${python.interpreter} setup.py test
> +  '';

If you're going to use pytest, we have a helper for that
```suggestion
  nativeBuildInputs = [ pytestrunner ];
  propagatedBuildInputs = [ aiohttp ];

  checkInputs = [ pytestCheckHook pytestcov pytest-asyncio ];
```
