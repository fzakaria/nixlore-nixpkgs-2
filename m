From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: init at 1.0.0b12
Date: Thu, 25 Jun 2020 23:01:03 +0000
Message-ID: <91448.rc445883929@nixpkgs.nixlore.dev>
In-Reply-To: <91448.rc445699140@nixpkgs.nixlore.dev>
References: <91448@nixpkgs.nixlore.dev> <91448.rc445699140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91448#discussion_r445883929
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

also, python2 has been EOL for 1/2 a year now, with active CVES. Personally I think it's a waste of time to try and support it, especially for new packages
