From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dill: 0.3.5.1 -> 0.3.6
Date: Tue, 08 Nov 2022 17:12:30 +0000
Message-ID: <198883.rc1016909251@nixpkgs.nixlore.dev>
In-Reply-To: <198883.rc1016488119@nixpkgs.nixlore.dev>
References: <198883@nixpkgs.nixlore.dev> <198883.rc1016488119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198883#discussion_r1016909251
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
> @@ -1,48 +1,38 @@
> [...]
> -    sha256 = "sha256-gWE7aQodblgHjUqGAzOJGgxJ4qx9wHo/DU4KRE6JMWo=";
> +    hash = "sha256-lh1o/TqnqtYN9xTZom33y1/7ZhMEAFpheLdtalwgObQ=";
>    };
>  
> -  checkInputs = [
> -    pytestCheckHook
> +  nativeBuildInputs = [
> +    setuptools

From inspecting [the source](https://github.com/uqfoundation/dill/search?q=setuptools), it's only used in setup.py, and it's also not specified as a runtime dependency in pyproject.toml or setup.py, so I think this is right.
