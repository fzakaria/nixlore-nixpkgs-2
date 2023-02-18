From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-bluetooth: unstable-2021-03-05 -> unstable-2023-02-03
Date: Sat, 18 Feb 2023 19:22:52 +0000
Message-ID: <215847.rc1111100827@nixpkgs.nixlore.dev>
In-Reply-To: <215847.rc1111092599@nixpkgs.nixlore.dev>
References: <215847@nixpkgs.nixlore.dev> <215847.rc1111092599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215847#discussion_r1111100827
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-bluetooth/default.nix b/pkgs/applications/misc/rofi-bluetooth/default.nix
> @@ -26,7 +27,10 @@ stdenv.mkDerivation rec {
>      install -D --target-directory=$out/bin/ ./rofi-bluetooth
>  
>      wrapProgram $out/bin/rofi-bluetooth \
> -      --prefix PATH ":" ${lib.makeBinPath [ rofi-unwrapped bluez ] }
> +      --prefix PATH ":" ${lib.makeBinPath [
> +        (if withWayland then rofi-wayland else rofi)

I'm sorry, but I don't quite understand what you mean to just rely on PATH. Do mean to not include a rofi version in the package at all and just rely on the user to add a rofi to path?
But I agree that rebuilding the entire package isn't great.
