From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaml-cpp*: Refactor, rename, adopt
Date: Tue, 31 Jan 2023 11:26:48 +0000
Message-ID: <213490.rc1091794785@nixpkgs.nixlore.dev>
In-Reply-To: <213490.patch.c9b4c7dccdbf@nixpkgs.nixlore.dev>
References: <213490@nixpkgs.nixlore.dev> <213490.patch.c9b4c7dccdbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213490#discussion_r1091794785
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # Don't install vendored gtest when running tests
> +    substituteInPlace test/CMakeLists.txt \
> +      --replace 'CMAKE_CURRENT_BINARY_DIR}/prefix"' 'CMAKE_CURRENT_BINARY_DIR}/prefix" EXCLUDE_FROM_ALL'
> +  '';

I think `"-DINSTALL_GTEST=OFF"` in `cmakeFlags` should have the same effect.
