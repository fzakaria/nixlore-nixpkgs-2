From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 3.3.10 -> 4.0.1
Date: Mon, 30 May 2022 23:36:03 +0000
Message-ID: <174842.rc885110474@nixpkgs.nixlore.dev>
In-Reply-To: <174842.rc883780167@nixpkgs.nixlore.dev>
References: <174842@nixpkgs.nixlore.dev> <174842.rc883780167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174842#discussion_r885110474
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,17 +1,24 @@
> -{ lib, stdenv, fetchFromGitHub, darwin, xxd }:
> +{ lib, stdenv, fetchFromGitHub, runCommand, darwin, xxd }:
>  
> +let
> +  buildSymlinks = runCommand "yabai-build-symlinks" { } ''
> +    mkdir -p $out/bin
> +    ln -s /usr/bin/xcrun /usr/bin/xcodebuild /usr/bin/tiffutil /usr/bin/qlmanage $out/bin

> We can't build it with the tools in nixpkgs, can we?

I tried to make it work, but there are a few problems that stopped me.

* SDK: x86_64-darwin SDK is too old. The minimum supported version of macOS is 10.13.
* clang: requires `ptrauth.h` (arm64e), which is still in the process of being upstreamed (see [D112941][1]) as far as I can tell.

There’s another issue. Yabai requires entitlements. There’s not no good way to do that right now in nixpkgs. The way to go is probably to use upstream’s binary like was done for iTerm.

[1]: https://reviews.llvm.org/D112941
