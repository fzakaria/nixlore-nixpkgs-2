From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: init at 1.0.0b12
Date: Thu, 25 Jun 2020 23:00:11 +0000
Message-ID: <91448.rc445883685@nixpkgs.nixlore.dev>
In-Reply-To: <91448.rc445699140@nixpkgs.nixlore.dev>
References: <91448@nixpkgs.nixlore.dev> <91448.rc445699140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91448#discussion_r445883685
X-GitHub-Login: jonringer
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

zope works fine in python 2.7, but you need to do something similar to https://nixos.org/nixpkgs/manual/#python.buildenv-function for it to work properly in nix.

I would say what you did is fine
