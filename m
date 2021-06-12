From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Sat, 12 Jun 2021 13:33:51 +0000
Message-ID: <126319.rc650393401@nixpkgs.nixlore.dev>
In-Reply-To: <126319.rc648232992@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev> <126319.rc648232992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#discussion_r650393401
X-GitHub-Login: blaggacao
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

Respectfully, I want to help clear up a potential misunderstanding. There is no copying involved with this repo, see: https://github.com/NixOS/nixpkgs/tree/master/pkgs%2Fdevelopment%2Fpython-modules%2Fwled

Those are only build instructions, so the copying happens on the user machine (or shared build infrastructure).

If that wasn't an actual concern, please ignore me.
