From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pypaBuildHook: fix conflicts via propagated inputs
Date: Tue, 12 Sep 2023 18:23:08 +0000
Message-ID: <254547.rc1323408276@nixpkgs.nixlore.dev>
In-Reply-To: <254547.rc1323203456@nixpkgs.nixlore.dev>
References: <254547@nixpkgs.nixlore.dev> <254547.rc1323203456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254547#discussion_r1323408276
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrap/build/default.nix b/pkgs/development/python-modules/bootstrap/build/default.nix
> @@ -40,10 +43,24 @@ let
> [...]
> +
> +    PYTHONPATH="${installer}/${python.sitePackages}" \
> +      ${python.interpreter} -m installer \
> +        --destdir "$out" --prefix "" dist/*.whl
> +
> +    mv $out/bin/pyproject-build $out/bin/pyproject-build-wrapped
> +    makeWrapper $out/bin/pyproject-build-wrapped $out/bin/pyproject-build \
> +      --prefix PYTHONPATH : "$out/${python.sitePackages}:${bootstrap-pyproject-hooks}/${python.sitePackages}:${bootstrap-packaging}/${python.sitePackages}:${bootstrap-tomli}/${python.sitePackages}"

Done that and split the statements into multiple lines for better readability.
