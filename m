From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] msgpack-{c,cxx}: init at 6.0.0
Date: Mon, 17 Jul 2023 14:02:42 +0000
Message-ID: <239153.rc1265416000@nixpkgs.nixlore.dev>
In-Reply-To: <239153.patch.99095c72dbc5@nixpkgs.nixlore.dev>
References: <239153@nixpkgs.nixlore.dev> <239153.patch.99095c72dbc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239153#discussion_r1265416000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/msgpack-c/default.nix b/pkgs/development/libraries/msgpack-c/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  cmakeFlags = [
> +    "-DMSGPACK_BUILD_EXAMPLES=OFF" # examples are not installed even if built
> +  ] ++ lib.optional (!doCheck) "-DMSGPACK_BUILD_TESTS=OFF";

Ideally we should check finalAttrs.doCheck
