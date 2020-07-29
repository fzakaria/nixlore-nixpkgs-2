From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nplusone and pytest-pythonpath Python packages
Date: Wed, 29 Jul 2020 18:07:41 +0000
Message-ID: <94054.rc462489793@nixpkgs.nixlore.dev>
In-Reply-To: <94054.patch.eefa8419b3c5@nixpkgs.nixlore.dev>
References: <94054@nixpkgs.nixlore.dev> <94054.patch.eefa8419b3c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94054#discussion_r462489793
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nplusone/default.nix b/pkgs/development/python-modules/nplusone/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0qdwpvvg7dzmksz3vqkvb27n52lq5sa8i06m7idnj5xk2dgjkdxg";
> +  };
> +
> +  # The tests assume the source code is in an nplusone/ directory. When using
> +  # the Nix sandbox, it will be in a source/ directory instead, making the
> +  # tests fail.
> +  patches = [ ./fix_tests.diff ];

I would prefer substituteInPlace over a diff, generally they are less likely to fail to apply when bumping the package.
```suggestion
  prePatch = ''
    substituteInPlace tests/conftest.py \
      --replace nplusone/tests/conftest source/tests/conftest
  '';
```
