From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.equinox: init at 0.10.11
Date: Tue, 08 Aug 2023 13:26:50 +0000
Message-ID: <247925.rc1287118566@nixpkgs.nixlore.dev>
In-Reply-To: <247925.rc1287098424@nixpkgs.nixlore.dev>
References: <247925@nixpkgs.nixlore.dev> <247925.rc1287098424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247925#discussion_r1287118566
X-GitHub-Login: GaetanLepage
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

I didn't know we could do that, thank you for the tip !
I was able to run the tests using `nix-build -A python310Packages.jaxtyping.passthru.tests`
