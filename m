From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-factoryboy: init at 2.0.3
Date: Mon, 01 Jun 2020 16:19:41 +0000
Message-ID: <89248.rc433342704@nixpkgs.nixlore.dev>
In-Reply-To: <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
References: <89248@nixpkgs.nixlore.dev> <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89248#discussion_r433342704
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-factoryboy/default.nix b/pkgs/development/python-modules/pytest-factoryboy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    pytestpep8
> +    mock
> +  ];
> +  checkPhase = ''
> +    pytest -vv -l --pep8 --ignore docs
> +  '';
> +
> +  propagatedBuildInputs = with pythonPackages; [ pytest inflection factory_boy ];

Move this line above the ``checkInputs``. Alphabetize
```suggestion
  propagatedBuildInputs = [ factory_boy inflection pytest ];
```
