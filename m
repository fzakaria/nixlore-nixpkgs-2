From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: mark as broken in macOS
Date: Sun, 09 Oct 2022 13:48:41 +0000
Message-ID: <195235.rc990791428@nixpkgs.nixlore.dev>
In-Reply-To: <195235.patch.8f292e361367@nixpkgs.nixlore.dev>
References: <195235@nixpkgs.nixlore.dev> <195235.patch.8f292e361367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195235#discussion_r990791428
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/default.nix b/pkgs/applications/emulators/retroarch/default.nix
> @@ -129,12 +129,7 @@ stdenv.mkDerivation rec {
>  
>    # Workaround for the following error affecting newer versions of Clang:
>    # ./config.def.h:xxx:x: error: 'TARGET_OS_TV' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
> -  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isClang [ "-Wno-undef-prefix" ]
> -    # Workaround build failure on -fno-common toolchains:
> -    #   duplicate symbol '_apple_platform' in:ui_cocoa.o cocoa_common.o
> -    # TODO: drop when upstream gets a fix for it:
> -    #   https://github.com/libretro/RetroArch/issues/14025

This PR was merged by upstream.
