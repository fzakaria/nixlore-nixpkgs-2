From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake/setup.sh: allow for cmakeBuildDir to be configured
Date: Sat, 02 Jul 2022 14:05:41 +0000
Message-ID: <170697.rc912366274@nixpkgs.nixlore.dev>
In-Reply-To: <170697.patch.3d17b4c305ce@nixpkgs.nixlore.dev>
References: <170697@nixpkgs.nixlore.dev> <170697.patch.3d17b4c305ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170697#discussion_r912366274
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
> @@ -25,8 +25,8 @@ cmakeConfigurePhase() {
>      fi
>  
>      if [ -z "${dontUseCmakeBuildDir-}" ]; then
> -        mkdir -p build
> -        cd build
> +        mkdir -p ${cmakeBuildDir:-build}
> +        cd ${cmakeBuildDir:-build}

Just a suggestion.

```suggestion
        cmakeBuildDir=${cmakeBuildDir:-_build_dir}
        mkdir -p ${cmakeBuildDir}
        cd ${cmakeBuildDir}
```

I believe it conveys better the idea of "if not set, set cmakeBuildDir to this default value"; also, being a variable that is used multiple times, it is better to concentrate its setting to one place.
And the unusual value `_build_dir` to avoid name clashing in the future.
