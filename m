From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Tue, 27 Jul 2021 06:25:11 +0000
Message-ID: <126032.rc677153413@nixpkgs.nixlore.dev>
In-Reply-To: <126032.rc676912151@nixpkgs.nixlore.dev>
References: <126032@nixpkgs.nixlore.dev> <126032.rc676912151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126032#discussion_r677153413
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1057,7 +1057,55 @@ The `validatePkgConfig` hook validates all pkg-config (`.pc`) files in a package
> [...]
> +
> +##### dontAddPrefix
> +
> +Avoid setting `-DCMAKE_INSTALL_PREFIX` to `$prefix`.
> +
> +##### doCheck
> +
> +Will run ctest tests when set to true. When set to false, it will avoid building and running tests.

So it seems this is true oy if ninja is an additional nativeBuildInput as its setup hook will set the "test" checkTarget, which CMake generates as a call to ctest.
In all other cases we need to manually set the checkTarget. (IMO we should do that automatically https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-439659995)
