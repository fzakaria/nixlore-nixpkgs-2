From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.allure-pytest: init at 2.9.45
Date: Thu, 11 Nov 2021 16:50:44 +0000
Message-ID: <142396.rc747662389@nixpkgs.nixlore.dev>
In-Reply-To: <142396.patch.5a13ad11ee26@nixpkgs.nixlore.dev>
References: <142396@nixpkgs.nixlore.dev> <142396.patch.5a13ad11ee26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142396#discussion_r747662389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allure-python-commons/default.nix b/pkgs/development/python-modules/allure-python-commons/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "setup_requires=['setuptools_scm']," "setup_requires=[],"
> +  '';
> +
> +  buildInputs = [ attrs pluggy six ];

This needs to be propogatedBuildInputs.
