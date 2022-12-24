From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Sat, 24 Dec 2022 01:38:48 +0000
Message-ID: <206742.rc1056712009@nixpkgs.nixlore.dev>
In-Reply-To: <206742.patch.f39abbc35004@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.patch.f39abbc35004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1056712009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -209,16 +217,12 @@ else let
>    dependencies = map (map lib.chooseDevOutputs) [
>      [
>        (map (drv: drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuild" depsBuildBuild))
> -      (map (drv: drv.__spliced.buildHost or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs
> -         ++ lib.optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
> -         ++ lib.optional stdenv.hostPlatform.isWindows ../../build-support/setup-hooks/win-dll-link.sh

Where did those lines go?
