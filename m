From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openloco: init at 23.02
Date: Wed, 22 Feb 2023 01:07:46 +0000
Message-ID: <217559.rc1113723060@nixpkgs.nixlore.dev>
In-Reply-To: <217559.patch.d6942e22f194@nixpkgs.nixlore.dev>
References: <217559@nixpkgs.nixlore.dev> <217559.patch.d6942e22f194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217559#discussion_r1113723060
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    substituteInPlace src/OpenLoco/src/Version.cpp --replace "#define NAME \"OpenLoco\"" '#define NAME "OpenLoco"
> +    #define OPENLOCO_VERSION_TAG "${version}"'
> +  '';
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-error=null-dereference";
> +
> +  buildInputs = [pkg-config libpng libzip openal SDL2 yaml-cpp span-lite gtest];
> +  nativeBuildInputs = [cmake];

```suggestion
  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    SDL2
    libpng
    libzip
    openal
    yaml-cpp
    span-lite 
    gtest
  ];
```

P.S.: is gtest truly needed?
