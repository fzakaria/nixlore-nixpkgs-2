From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.equinox: init at 0.10.11
Date: Tue, 08 Aug 2023 13:11:34 +0000
Message-ID: <247925.rc1287098424@nixpkgs.nixlore.dev>
In-Reply-To: <247925.patch.df9a844ef768@nixpkgs.nixlore.dev>
References: <247925@nixpkgs.nixlore.dev> <247925.patch.df9a844ef768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247925#discussion_r1287098424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    numpy
> +    typeguard
> +    typing-extensions
> +  ];
> +
> +  # Tests have to be skipped because they require equinox which itself has this package (jaxtyping)
> +  # as build dependency. Hence there is a circular dependency problem.
> +  doCheck = false;

There are other packages which have similar problems and solve them by only running the tests in passthru. You can find examples by greping for doCheck near passthru.
