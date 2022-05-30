From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 3.3.10 -> 4.0.1
Date: Mon, 30 May 2022 07:16:30 +0000
Message-ID: <174842.rc884494458@nixpkgs.nixlore.dev>
In-Reply-To: <174842.rc883780167@nixpkgs.nixlore.dev>
References: <174842@nixpkgs.nixlore.dev> <174842.rc883780167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174842#discussion_r884494458
X-GitHub-Login: sudosubin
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

When I tried, it couldn't build with other nixpkgs tools like `xcbuild`.
