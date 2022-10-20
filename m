From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.demetriek: init at 0.4.0
Date: Thu, 20 Oct 2022 11:07:06 +0000
Message-ID: <196811.rc1000485189@nixpkgs.nixlore.dev>
In-Reply-To: <196811.patch.d6a2e039bb32@nixpkgs.nixlore.dev>
References: <196811@nixpkgs.nixlore.dev> <196811.patch.d6a2e039bb32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196811#discussion_r1000485189
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/demetriek/default.nix b/pkgs/development/python-modules/demetriek/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    # Upstream doesn't set a version for the pyproject.toml
> +    substituteInPlace pyproject.toml \
> +      --replace "0.0.0" "${version}" \
> +      --replace "--cov" ""
> +  '';

Please move this up just below the src fetcher. This is where we generally keep the patch phase.
