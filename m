From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-factoryboy: init at 2.0.3
Date: Tue, 02 Jun 2020 12:59:58 +0000
Message-ID: <89248.rc433855374@nixpkgs.nixlore.dev>
In-Reply-To: <89248.rc433341438@nixpkgs.nixlore.dev>
References: <89248@nixpkgs.nixlore.dev> <89248.rc433341438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89248#discussion_r433855374
X-GitHub-Login: drewrisinger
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

Huh, interesting. I've never seen that done before. In that case, I would either remove the addopts in ``postPatch`` (i.e. ``substituteInPlace tox.ini --replace "oldstring" ""``, or just leave it as is b/c it doesn't hurt anything.
Also, please mark other comments as resolved, it makes it easier to read this PR.
