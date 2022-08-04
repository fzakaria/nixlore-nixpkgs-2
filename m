From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 09:09:53 +0000
Message-ID: <183099.rc937541708@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937157649@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937157649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937541708
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +        --replace "pyocd>=0.28.3,<=0.31.0" "pyocd"
> +  '';
> +
> +  propagatedBuildInputs = [
> +    asn1crypto
> +    astunparse
> +    bincopy
> +    binutils.bintools # required for ctypes to find libcrypto (https://github.com/dbt-labs/dbt-core/issues/3366#issuecomment-849764321)

That would probably require patching the python interpreter (see https://github.com/NixOS/nixpkgs/issues/176917)
