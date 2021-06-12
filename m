From: "frenck" <frenck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Sat, 12 Jun 2021 12:27:22 +0000
Message-ID: <126319.rc650387316@nixpkgs.nixlore.dev>
In-Reply-To: <126319.rc648232992@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev> <126319.rc648232992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#discussion_r650387316
X-GitHub-Login: frenck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wled/default.nix b/pkgs/development/python-modules/wled/default.nix
> @@ -36,10 +42,17 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  postPatch = ''
> +    # Upstream doesn't set a version for the pyproject.toml
> +    substituteInPlace pyproject.toml \
> +      --replace "0.0.0" "${version}" \
> +      --replace "--cov" ""
> +  '';

No

If you want the release, it is published on PyPi.

But I rather see my code not being copied into this repository. Thanks for respecting that.
