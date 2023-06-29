From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Thu, 29 Jun 2023 13:59:25 +0000
Message-ID: <239450.rc1246663441@nixpkgs.nixlore.dev>
In-Reply-To: <239450.r1505363070@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.r1505363070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1246663441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout-ce/default.nix b/pkgs/games/fallout-ce/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  buildInputs = [ cmake SDL2 ];
> +  hardeningDisable = [ "format" ];
> +  preConfigure = ''
> +    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "FetchContent_Populate" "#FetchContent_Populate"
> +    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "{fpattern_SOURCE_DIR}" "${finalAttr.fpattern}"
> +    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "$/nix/" "/nix/"

```suggestion
    substituteInPlace third_party/fpattern/CMakeLists.txt \
      --replace "FetchContent_Populate" "#FetchContent_Populate" \
      --replace "{fpattern_SOURCE_DIR}" "${finalAttr.fpattern}" \
      --replace "$/nix/" "/nix/"
```
please move this to postPatch
