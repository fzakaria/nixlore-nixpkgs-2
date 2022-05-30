From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Mon, 30 May 2022 15:10:46 +0000
Message-ID: <175349.rc884923397@nixpkgs.nixlore.dev>
In-Reply-To: <175349.rc884366458@nixpkgs.nixlore.dev>
References: <175349@nixpkgs.nixlore.dev> <175349.rc884366458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884923397
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -43,6 +69,18 @@ buildPythonPackage rec {
> [...]
> +  preBuild = ''
> +    PYTHONPATH=$PWD:$PYTHONPATH make docs
> +  '';
> +
> +  # Layout documentation in same way as "sphinxHook" does.
> +  postInstall = ''
> +    mkdir -p $out/share/doc/$name
> +    mv ./site $out/share/doc/$name/html

Quite the opposite. It does not make sense for binary package `foo-doc` to install stuff
into `/usr/share/doc/foo-$version` with dpkg because you won't be able to install multiple version of `foo-doc` at same time anyway. With Nix you can.
