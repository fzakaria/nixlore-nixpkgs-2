From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake/setup.sh: allow for cmakeBuildDir to be configured
Date: Sat, 30 Jul 2022 05:03:43 +0000
Message-ID: <170697.rc933747126@nixpkgs.nixlore.dev>
In-Reply-To: <170697.rc912366274@nixpkgs.nixlore.dev>
References: <170697@nixpkgs.nixlore.dev> <170697.rc912366274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170697#discussion_r933747126
X-GitHub-Login: smancill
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

Following the convention in the stdenv, it should be:

```
: ${cmakeBuildDir:=build}
```

See: https://github.com/NixOS/nixpkgs/blob/334071af91e4202b1dd1ad435721a8c016e79ff1/pkgs/stdenv/generic/setup.sh#L1009-L1011
