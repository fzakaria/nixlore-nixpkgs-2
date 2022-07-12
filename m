From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Tue, 12 Jul 2022 19:20:01 +0000
Message-ID: <180931.rc919323192@nixpkgs.nixlore.dev>
In-Reply-To: <180931.rc917449711@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.rc917449711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r919323192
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

The function is perfectly fine.

What I'm concerned about here is that `apple_sdk_11_0.stdenv` is still using the 10.12 SDK somehow. Having a bootstrap stage is totally reasonable if that's what it takes. If it's no problem whatsoever then so much the better : )
