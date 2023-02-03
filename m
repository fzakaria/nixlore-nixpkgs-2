From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.returns: init at 0.19.0
Date: Fri, 03 Feb 2023 06:01:23 +0000
Message-ID: <212049.rc1095385369@nixpkgs.nixlore.dev>
In-Reply-To: <212049.patch.cb28b010b1a3@nixpkgs.nixlore.dev>
References: <212049@nixpkgs.nixlore.dev> <212049.patch.cb28b010b1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212049#discussion_r1095385369
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    typing-extensions
> +  ];
> +
> +  # Tests cannot be run because they require data that isn't included in the
> +  # release tarball.

If the data is in git repo but not on pypi, just use `fetchFromGitHub` instead of `fetchPypi`, a debian developer once told me that building from pypi releases is actually discouraged for them.
