From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rich: init at 8.0.0
Date: Mon, 12 Oct 2020 17:20:59 +0000
Message-ID: <100273.rc503432833@nixpkgs.nixlore.dev>
In-Reply-To: <100273.rc503335413@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev> <100273.rc503335413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273#discussion_r503432833
X-GitHub-Login: jonringer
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

seeing as the test suite is invoked through "make test", it may be required there.

However, it would probably be best to look at the command that `make test` is running, and just run it without coverage plugins.
