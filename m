From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rich: init at 8.0.0
Date: Mon, 12 Oct 2020 14:29:45 +0000
Message-ID: <100273.rc503335413@nixpkgs.nixlore.dev>
In-Reply-To: <100273.patch.d81c52bd167b@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev> <100273.patch.d81c52bd167b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273#discussion_r503335413
X-GitHub-Login: mweinelt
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

We generally don't require coverage tests, since they are of no use to us. If you can skip them easily that would be appreciated.
