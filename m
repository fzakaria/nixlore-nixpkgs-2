From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Fri, 23 Dec 2022 19:38:49 +0000
Message-ID: <206742.rc1056622155@nixpkgs.nixlore.dev>
In-Reply-To: <206742.rc1054356350@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.rc1054356350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1056622155
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -209,16 +217,12 @@ else let
> [...]
>      [
>        (map (drv: drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuild" depsBuildBuild))
> -      (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs
> -         ++ lib.optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
> -         ++ lib.optional stdenv.hostPlatform.isWindows ../../build-support/setup-hooks/win-dll-link.sh
> -         ++ lib.optionals doCheck checkInputs
> -         ++ lib.optionals doInstallCheck' installCheckInputs))
> +      (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs'))

it only adds a type check. It should not add errors to derivations that already evaluate.
