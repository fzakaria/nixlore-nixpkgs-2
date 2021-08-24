From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Tue, 24 Aug 2021 03:15:35 +0000
Message-ID: <134913.rc694458638@nixpkgs.nixlore.dev>
In-Reply-To: <134913.rc693842752@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev> <134913.rc693842752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#discussion_r694458638
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
> @@ -1,37 +1,55 @@
> [...]
> -  # fetch newer version of platform.h which correctly supports gcc 7.3
> -  gcc7PlatformPatch = fetchurl {
> -    url = "https://raw.githubusercontent.com/g-truc/glm/384dab02e45a8ad3c1a3fa0906e0d5682c5b27b9/glm/simd/platform.h";
> -    sha256 = "0ym0sgwznxhfyi014xs55x3ql7r65fjs34sqb5jiaffkdhkqgzia";
> -  };
> +  installPhase = let
> +    sourceDir = "$NIX_BUILD_TOP/$sourceRoot";
> +  in ''

I thought about it and just use `..` (because the working directory when using CMake is `build`), but the previous version of the derivation was doing it like that, and I thought that maybe I should not change it. I also checked that several other derivations use the same `NIX_BUILD_TOP` environment variable, that's why I kept it.

```
$ rg --files-with-matches  NIX_BUILD_TOP pkgs | wc -l
      68
```
