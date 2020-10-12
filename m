From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rich: init at 8.0.0
Date: Mon, 12 Oct 2020 19:09:26 +0000
Message-ID: <100273.rc503482873@nixpkgs.nixlore.dev>
In-Reply-To: <100273.rc503335413@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev> <100273.rc503335413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273#discussion_r503482873
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postPatch = ''
> +   sed -i 's/setuptools.setup(name="rich")/setuptools.setup(name="rich", packages=setuptools.find_packages())/g' setup.py
> +  '';
> +
> +  propagatedBuildInputs = [ typing-extensions pygments recommonmark colorama ];
> +
> +  checkInputs = [ pytest pytestcov ];

Thanks for the feedback. This is the command called: [`pytest --cov-report term-missing --cov=rich tests/ -vv`](https://github.com/willmcgugan/rich/blob/master/Makefile#L2). I guess the `-vv` can be omitted as well? I'll update the PR.
