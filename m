From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy-views: init at 0.3.2
Date: Sun, 16 Apr 2023 13:16:42 +0000
Message-ID: <226257.rc1167923123@nixpkgs.nixlore.dev>
In-Reply-To: <226257.rc1167905706@nixpkgs.nixlore.dev>
References: <226257@nixpkgs.nixlore.dev> <226257.rc1167905706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226257#discussion_r1167923123
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-views/default.nix b/pkgs/development/python-modules/sqlalchemy-views/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-MJgikWXo3lpMsSYbb5sOSOTbJPOx5gEghW1V9jKvHKU=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +  propagatedBuildInputs = [ sqlalchemy ];
> +  nativeCheckInputs = [ pytestCheckHook pytest-cov ];
> +
> +  pythonImportsCheck = [ "sqlalchemy_views" ];

> Patch out calls to pytest-cov and drop it from nativeCheckInputs

This seems like unnecessary additional work. Any particular reason we can't leave it as is?
