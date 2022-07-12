From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Tue, 12 Jul 2022 18:57:31 +0000
Message-ID: <180931.rc919306797@nixpkgs.nixlore.dev>
In-Reply-To: <180931.rc917449711@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.rc917449711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r919306797
X-GitHub-Login: reckenrode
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

It’s the 10.12 stdenv with the compiler and SDK Libsystem replaced. This is the same implementation as in current master just moved to a new file and with build/hostPlatform overridden. I couldn’t see a way to build a pure 11.0 SDK without doing surgery on the Darwin stdenv definition.

I originally wrote the `overridePlatformDarwinVersions` function to use with overriding the GCC stdenv, but it turns out that builds fine from the private nixpkgs. If it would improve clarity, I can inline the function definition, so it’s more like how things are currently on master.
