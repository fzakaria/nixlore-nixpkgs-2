From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: init at 1.0.0b12
Date: Thu, 25 Jun 2020 16:49:52 +0000
Message-ID: <91448.rc445699140@nixpkgs.nixlore.dev>
In-Reply-To: <91448.patch.9f3d15f2df7d@nixpkgs.nixlore.dev>
References: <91448@nixpkgs.nixlore.dev> <91448.patch.9f3d15f2df7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91448#discussion_r445699140
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    colorama django flask gevent psutil pytest
> +    pytest-timeout pytest_xdist requests
> +  ];
> +
> +  # Override default arguments in pytest.ini
> +  checkPhase = "pytest --timeout 0 -n $NIX_BUILD_CORES"
> +               # gevent fails to import zope.interface with Python 2.7
> +               + stdenv.lib.optionalString isPy27 " -k 'not test_gevent'";

Does anyone have any insight on why this could be failing for Python 2.7, but not Python 3.8? Based on the 
[test log](https://github.com/NixOS/nixpkgs/files/4832682/tests-260.log) zope.interface is included in `PYTHONPATH`. Could it be related to zope.interface using nested directories without `__init__.py`?
