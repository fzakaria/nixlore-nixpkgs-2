From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-gravatar: init at 0.5.0
Date: Sun, 16 Jan 2022 23:13:44 +0000
Message-ID: <155214.rc785539626@nixpkgs.nixlore.dev>
In-Reply-To: <155214.patch.aad4d13f529e@nixpkgs.nixlore.dev>
References: <155214@nixpkgs.nixlore.dev> <155214.patch.aad4d13f529e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155214#discussion_r785539626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-gravatar/default.nix b/pkgs/development/python-modules/flask-gravatar/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  # use pycodestyle as a replacement for the removed pep8.
> +  # Since there is no pytest-pycodestyle plugin in nixpkgs
> +  # use it separately after the pytestCheckHook
> +  postCheck = ''
> +    ${pycodestyle}/bin/pycodestyle --statistics --ignore=E305,E501,W293 \
> +                                   --exclude=docs/conf.py,docs/_themes/flask_theme_support.py

Does this only check for style things or has real tests? if it is only the former we can skip it.
