From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Mon, 02 Jan 2023 20:21:56 +0000
Message-ID: <208793.rc1060180642@nixpkgs.nixlore.dev>
In-Reply-To: <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.patch.9c4e43ab70c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1060180642
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -293,27 +311,22 @@ rec {
> [...]
> +
> +      for i in ${platform-tools}/bin/*
>        do
>            ln -s $i $out/bin
>        done
>  
> -      find $PWD/tools/bin -not -path '*/\.*' -type f -executable -mindepth 1 -maxdepth 1 | while read i
> +      for i in ${emulator}/bin/*

for i in ${emulator}/bin/*; do
