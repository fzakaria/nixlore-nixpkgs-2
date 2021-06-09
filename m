From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Wed, 09 Jun 2021 12:00:49 +0000
Message-ID: <126319.rc648232992@nixpkgs.nixlore.dev>
In-Reply-To: <126319.patch.d2b06a1c2d6c@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev> <126319.patch.d2b06a1c2d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#discussion_r648232992
X-GitHub-Login: mweinelt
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

Can we convince the upstream to set the version?
