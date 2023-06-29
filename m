From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fallout2-ce: init at 1.2.0
Date: Thu, 29 Jun 2023 13:55:55 +0000
Message-ID: <239451.rc1246658413@nixpkgs.nixlore.dev>
In-Reply-To: <239451.patch.8f17339e9970@nixpkgs.nixlore.dev>
References: <239451@nixpkgs.nixlore.dev> <239451.patch.8f17339e9970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239451#discussion_r1246658413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout2-ce/default.nix b/pkgs/games/fallout2-ce/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  buildInputs = [ cmake SDL2 zlib ];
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
Please move this to postPatch. Can we use our system libraries?
