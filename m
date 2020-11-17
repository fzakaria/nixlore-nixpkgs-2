From: "basile-henry" <basile-henry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reproducible setuptools
Date: Tue, 17 Nov 2020 12:43:23 +0000
Message-ID: <104009.rc525125054@nixpkgs.nixlore.dev>
In-Reply-To: <104009.rc525118869@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev> <104009.rc525118869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009#discussion_r525125054
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/44.0.nix b/pkgs/development/python-modules/setuptools/44.0.nix
> @@ -27,14 +27,23 @@ let
> [...]
> +
>      buildPhase = ''
>        ${python.pythonForBuild.interpreter} bootstrap.py
>        ${python.pythonForBuild.interpreter} setup.py sdist --formats=gztar
> +
> +      # Here we untar the sdist and retar it in order to control the timestamps
> +      # of all the files included
> +      tar -xzf dist/${pname}-${version}.post0.tar.gz -C dist/

Yes, the name of the release tag `post0` is deterministic now (it used to contain the date). The patch of `setup.cfg` ensures that.

It is possible that an update of the source changes that (if the build system upstream is updated), but I would assume that the `tag-date.patch` would also need to be updated then. If/when that happens this `buildPhase` should fail loudly, so I don't think hardcoding it is an issue.

If you have any suggestion to make this better, do tell! :smile:
