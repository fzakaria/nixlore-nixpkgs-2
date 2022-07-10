From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Sun, 10 Jul 2022 21:37:43 +0000
Message-ID: <180931.rc917449711@nixpkgs.nixlore.dev>
In-Reply-To: <180931.patch.a051cd4c159f@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.patch.a051cd4c159f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r917449711
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/pkg-compatibility.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/pkg-compatibility.nix
> @@ -0,0 +1,60 @@
> [...]
> +    let
> +      clang = stdenv.cc.override rec {
> +        bintools = stdenv.cc.bintools.override { inherit libc; };
> +        libc = darwinPackages.Libsystem;
> +      };
> +    in
> +    if !needsOverrides then stdenv
> +    else overridePlatformDarwinVersions (pkgs.overrideCC stdenv clang) "10.12" "11.0";

I'm having some trouble keeping track of all the overrides.
Is this stdenv the standard stdenv, based on the source releases for 10.12, with an overridden compiler that is based on SDK Libsystem? Is that the only reference to system libraries from stdenv? Or is this completely taken care of by the inherit in callPackage?
