From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake/setup.sh: allow for cmakeBuildDir to be configured
Date: Tue, 02 Aug 2022 20:57:02 +0000
Message-ID: <170697.rc936020436@nixpkgs.nixlore.dev>
In-Reply-To: <170697.rc912366274@nixpkgs.nixlore.dev>
References: <170697@nixpkgs.nixlore.dev> <170697.rc912366274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170697#discussion_r936020436
X-GitHub-Login: jonringer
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

I like it
