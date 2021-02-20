From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sat, 20 Feb 2021 20:20:17 +0000
Message-ID: <113122.rc579704150@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r579704150
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -53,7 +53,8 @@ let
>    dynamicLinker =
>      /**/ if libc == null then null
>      else if targetPlatform.libc == "musl"             then "${libc_lib}/lib/ld-musl-*"
> -    else if targetPlatform.libc == "bionic"           then "/system/bin/linker"
> +    else if (targetPlatform.libc == "bionic" && targetPlatform.parsed.cpu.bits == 32) then "/system/bin/linker"
> +    else if (targetPlatform.libc == "bionic" && targetPlatform.parsed.cpu.bits == 64) then "/system/bin/linker64"

```suggestion
    else if (targetPlatform.libc == "bionic" && targetPlatform.is32bit) then "/system/bin/linker"
    else if (targetPlatform.libc == "bionic" && targetPlatform.is64bit) then "/system/bin/linker64"
```
