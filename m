From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.allure-pytest: init at 2.9.45
Date: Fri, 12 Nov 2021 22:53:36 +0000
Message-ID: <142396.rc748629186@nixpkgs.nixlore.dev>
In-Reply-To: <142396.patch.5a13ad11ee26@nixpkgs.nixlore.dev>
References: <142396@nixpkgs.nixlore.dev> <142396.patch.5a13ad11ee26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142396#discussion_r748629186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allure-python-commons/default.nix b/pkgs/development/python-modules/allure-python-commons/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "setup_requires=['setuptools_scm']," "setup_requires=[],"
> +  '';
> +
> +  propagatedBuildInputs = [ attrs pluggy six ];
> +

Are there any tests we can run? Please add a pythonImportsCheck.
