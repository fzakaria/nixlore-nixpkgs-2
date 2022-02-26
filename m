From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonmin: init at 1.8.8
Date: Sat, 26 Feb 2022 17:06:00 +0000
Message-ID: <161883.rc815332339@nixpkgs.nixlore.dev>
In-Reply-To: <161883.patch.5122b3eeaf14@nixpkgs.nixlore.dev>
References: <161883@nixpkgs.nixlore.dev> <161883.patch.5122b3eeaf14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161883#discussion_r815332339
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/bonmin/default.nix b/pkgs/development/libraries/science/math/bonmin/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    gfortran
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    blas

I would recommend to add an assert ensuring a BLAS/LAPCK LP64 interface.
I.e. `assert (!blas.isILP64) && (!lapack.isILP64)`
