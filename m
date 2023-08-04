From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moderngl-window: 2.4.2 -> 2.4.4
Date: Fri, 04 Aug 2023 02:35:40 +0000
Message-ID: <245046.rc1283913093@nixpkgs.nixlore.dev>
In-Reply-To: <245046.patch.d6a8f303ef33@nixpkgs.nixlore.dev>
References: <245046@nixpkgs.nixlore.dev> <245046.patch.d6a8f303ef33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245046#discussion_r1283913093
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl_window/default.nix b/pkgs/development/python-modules/moderngl_window/default.nix
> @@ -28,11 +28,14 @@ buildPythonPackage rec {
> [...]
> +  pythonImportsCheck = [ "moderngl_window" ];
> +
>    meta = with lib; {
>      homepage = "https://github.com/moderngl/moderngl_window";
>      description = "Cross platform helper library for ModernGL making window creation and resource loading simple";
>      license = licenses.mit;
> -    platforms = platforms.linux; # should be mesaPlatforms, darwin build breaks.
> +    meta.broken = stdenv.isDarwin; # darwin build breaks

please add `stdenv` to top-level inputs.
