From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytm: init at 1.2.0
Date: Tue, 26 Oct 2021 05:53:35 +0000
Message-ID: <142609.rc736173775@nixpkgs.nixlore.dev>
In-Reply-To: <142609.rc736083823@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev> <142609.rc736083823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609#discussion_r736173775
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, graphviz
> +, pandoc
> +, plantuml
> +}:
> +
> +let
> +  pydal' = pydal.overrideAttrs (old: rec {
> +    version = "20200714.1";

This is weird. I added the override because i got the build error and now the error vanished.
Well, thanks for double checking, override removed.
Not so weird after all:
Initially I used the tarball from pypi, which has `install_requires = ['pydal>=20200714.1,<20200714.2']` in the `setup.py`.
