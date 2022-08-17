From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Wed, 17 Aug 2022 09:45:05 +0000
Message-ID: <152160.rc947698295@nixpkgs.nixlore.dev>
In-Reply-To: <152160.patch.258fef3f7c66@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.patch.258fef3f7c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r947698295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pytest.ini \
> +      --replace "--cov=cache_memoize --cov-report xml --cov-report term --cov-report html" ""
> +  '';
> +
> +  postInstall = ''
> +    ${lib.getBin sphinx}/bin/sphinx-build docs $doc
> +  '';

```suggestion
  nativeBuildInputs = [
    sphinx
  ];

  postInstall = ''
    sphinx-build docs $doc
  '';
```
