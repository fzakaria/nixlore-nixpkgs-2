From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 06:38:07 +0000
Message-ID: <121648.rc625539103@nixpkgs.nixlore.dev>
In-Reply-To: <121648.patch.43c68b0aa17d@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.patch.43c68b0aa17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625539103
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-regressions/default.nix b/pkgs/development/python-modules/pytest-regressions/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/ESSS/pytest-regressions/commit/ffad2c7fd1d110f420f4e3ca3d39d90cae18a972.patch";
> +      sha256 = "sha256-bUna7MnMV6u9oEaZMsFnr4gE28rz/c0O2+Hyk291+l0=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +  propagatedBuildInputs = [ numpy pandas pillow pytest pytest-datadir pyyaml ];

`pytest` should not be in `propagatedBuildInputs` but in `buildInputs` to make it possible to override.
