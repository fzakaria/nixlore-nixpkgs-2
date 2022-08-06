From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Sat, 06 Aug 2022 05:33:56 +0000
Message-ID: <183051.rc939486813@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc939341636@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc939341636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r939486813
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -29,31 +30,23 @@ buildPythonPackage rec {
> [...]
> +      doInstallCheck = false; # needed to break dependency cycle
> +    }))
>      numpy
>      opt-einsum
>      scipy
>      typing-extensions
> -  ];
> +  ] ++ etils.optional-dependencies.epath;

This is because jax includes `etils[epath]` in `install_requires`: https://github.com/google/jax/blob/jax-v0.3.15/setup.py#L52
