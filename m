From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Tue, 03 Jan 2023 19:19:35 +0000
Message-ID: <206742.rc1060884673@nixpkgs.nixlore.dev>
In-Reply-To: <206742.rc1056712009@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.rc1056712009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1060884673
X-GitHub-Login: symphorien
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

line 209 and 210
