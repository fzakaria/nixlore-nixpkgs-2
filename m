From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella 0.16.1 -> 0.17.0
Date: Fri, 16 Apr 2021 10:46:23 +0000
Message-ID: <119604.rc614744219@nixpkgs.nixlore.dev>
In-Reply-To: <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
References: <119604@nixpkgs.nixlore.dev> <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119604#discussion_r614744219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -1,45 +1,66 @@
> [...]
> +    sed -i -e 's|''${STRACCIATELLA_LIBRARIES}|${libstracciatella}/lib/libstracciatella_c_api.a dl pthread|g' CMakeLists.txt
> +    sed -i -e 's|set(JA2_INCLUDES "")|set(JA2_INCLUDES "${libstracciatella}/include/stracciatella")|g' CMakeLists.txt
> +    sed -i -e 's|''${CMAKE_BINARY_DIR}/lib-stracciatella/bin/ja2-resource-pack''${CMAKE_EXECUTABLE_SUFFIX}|${libstracciatella}/bin/ja2-resource-pack|g' CMakeLists.txt
> +
> +
> +    # Patch dependencies that are usually loaded by url
> +    sed -i -e 's|${stringTheoryUrl}|file://${stringTheory}|g' dependencies/lib-string_theory/builder/CMakeLists.txt.in
> +    sed -i -e 's|${gtestUrl}|file://${gtest}|g' dependencies/lib-gtest/getter/CMakeLists.txt.in

I think a patch would be preferred here because it does not break that easily and would be less complex. Alternative would be to use substituteInPlace which logs if a pattern no longer matches but I am not sure if that could be used for every case.
