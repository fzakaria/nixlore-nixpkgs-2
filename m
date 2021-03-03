From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Wed, 03 Mar 2021 12:35:51 +0000
Message-ID: <113122.rc586380654@nixpkgs.nixlore.dev>
In-Reply-To: <113122.rc579704150@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.rc579704150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r586380654
X-GitHub-Login: s1341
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

what do you mean? It wasn't reverted... I don't think.
