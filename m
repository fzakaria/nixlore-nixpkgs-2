From: "winpat" <winpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-factoryboy: init at 2.0.3
Date: Tue, 02 Jun 2020 10:36:38 +0000
Message-ID: <89248.rc433780549@nixpkgs.nixlore.dev>
In-Reply-To: <89248.rc433341438@nixpkgs.nixlore.dev>
References: <89248@nixpkgs.nixlore.dev> <89248.rc433341438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89248#discussion_r433780549
X-GitHub-Login: winpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-factoryboy/default.nix b/pkgs/development/python-modules/pytest-factoryboy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  # The project uses tox, which we can't. So we simply run pytest manually.
> +  checkInputs = with pythonPackages; [
> +    pytest
> +    pytestcache
> +    pytestcov
> +    pytestpep8
> +    mock
> +  ];

I've just learned that pytest reuses `addopts = -vv -l --pep8` from the tox.ini[1].  I did not find a way to disable this behaviour. We could delete tox.ini or simply leave it as it is? What do you think?

[1] - https://docs.pytest.org/en/latest/customize.html
