From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chess: init at 1.6.1
Date: Thu, 12 Aug 2021 08:22:19 +0000
Message-ID: <133578.rc687495194@nixpkgs.nixlore.dev>
In-Reply-To: <133578@nixpkgs.nixlore.dev>
References: <133578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133578#discussion_r687495194
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-chess/default.nix b/pkgs/development/python-modules/python-chess/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "chess";
> +    sha256 = "sha256-lmumSDVZ3A+fOr1vryvKLhBVBGavQjvnmodlY509zTM=";
> +  };
> +
> +  doCheck = false;

It looks like that [`test.py`](https://github.com/niklasf/python-chess/blob/master/test.py) could contain unit test. It that file is not part of the source that is shipped through PyPI then we could switch to fetching from GitHub (`fetchFromGitHub`).

Please add `pythonImportsCheck` as additional safe-guard.
