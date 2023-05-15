From: "kidanger" <kidanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpv: init at 0.8.1
Date: Mon, 15 May 2023 18:55:55 +0000
Message-ID: <229180.rc1194239147@nixpkgs.nixlore.dev>
In-Reply-To: <229180.rc1193848493@nixpkgs.nixlore.dev>
References: <229180@nixpkgs.nixlore.dev> <229180.rc1193848493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229180#discussion_r1194239147
X-GitHub-Login: kidanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpv/default.nix b/pkgs/applications/graphics/vpv/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  cmakeFlags = [
> +    "-DUSE_GDAL=ON"
> +    "-DUSE_OCTAVE=ON"
> +    "-DVPV_VERSION=v${finalAttrs.version}"
> +    "-DBUILD_TESTING=ON"
> +  ];
> +
> +  doCheck = true;

Indeed the tests sometimes fail, the issue is known but I forgot about it. I've removed the `doCheck`, and I will put it back once this is fixed upstream.
