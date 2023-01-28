From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Mesa spring cleaning
Date: Sat, 28 Jan 2023 13:35:26 +0000
Message-ID: <213158.rc1089734476@nixpkgs.nixlore.dev>
In-Reply-To: <213158.rc1089733430@nixpkgs.nixlore.dev>
References: <213158@nixpkgs.nixlore.dev> <213158.rc1089733430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213158#discussion_r1089734476
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -137,6 +137,9 @@ self = stdenv.mkDerivation {
>      "-Dgbm-backends-path=${libglvnd.driverLink}/lib/gbm:${placeholder "out"}/lib/gbm"
>    ] ++ lib.optionals stdenv.isLinux [
>      "-Dglvnd=true"
> +
> +    # Enable RT for Intel hardware
> +    "-Dintel-clc=enabled"

No, this is a dependency for RT, which uses compute shaders on Intel cards.
