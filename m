From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krunvm: add support for darwin
Date: Wed, 17 Aug 2022 05:37:36 +0000
Message-ID: <187003.rc947469720@nixpkgs.nixlore.dev>
In-Reply-To: <187003.rc947458202@nixpkgs.nixlore.dev>
References: <187003@nixpkgs.nixlore.dev> <187003.rc947458202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187003#discussion_r947469720
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libkrunfw/default.nix b/pkgs/development/libraries/libkrunfw/default.nix
> @@ -44,6 +51,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/containers/libkrunfw";
>      license = with licenses; [ lgpl2Only lgpl21Only ];
>      maintainers = with maintainers; [ nickcao ];
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

Then you can just add aarch64-darwin to platforms, it looks cleaner this way.
