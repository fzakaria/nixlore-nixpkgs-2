From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Wed, 05 Jul 2023 12:53:41 +0000
Message-ID: <239450.rc1253065449@nixpkgs.nixlore.dev>
In-Reply-To: <239450.r1514447999@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.r1514447999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1253065449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout-ce/default.nix b/pkgs/games/fallout-ce/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = [ SDL2 ];
> +  hardeningDisable = [ "format" ];
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=RelWithDebInfo" ];
> +
> +  postPatch = ''
> +    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "FetchContent_Populate" "#FetchContent_Populate"
> +    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "{fpattern_SOURCE_DIR}" "${fpattern}/include"
> +    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "$/nix/" "/nix/"

```suggestion
    substituteInPlace third_party/fpattern/CMakeLists.txt \
      --replace "FetchContent_Populate" "#FetchContent_Populate" \
      --replace "{fpattern_SOURCE_DIR}" "${fpattern}/include" \
      --replace "$/nix/" "/nix/"
```
