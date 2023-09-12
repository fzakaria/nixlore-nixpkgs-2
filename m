From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pypaBuildHook: fix conflicts via propagated inputs
Date: Tue, 12 Sep 2023 15:16:11 +0000
Message-ID: <254547.rc1323201836@nixpkgs.nixlore.dev>
In-Reply-To: <254547.patch.c57e6b692ab0@nixpkgs.nixlore.dev>
References: <254547@nixpkgs.nixlore.dev> <254547.patch.c57e6b692ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254547#discussion_r1323201836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrap/build/default.nix b/pkgs/development/python-modules/bootstrap/build/default.nix
> @@ -40,10 +43,24 @@ let
> [...]
> +    runHook preInstall
> +
> +    PYTHONPATH="${installer}/${python.sitePackages}" \
> +      ${python.interpreter} -m installer \
> +        --destdir "$out" --prefix "" dist/*.whl
> +
> +    mv $out/bin/pyproject-build $out/bin/pyproject-build-wrapped
> +    makeWrapper $out/bin/pyproject-build-wrapped $out/bin/pyproject-build \

Can't we use wrapProgram here?
