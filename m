From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-bluetooth: unstable-2021-03-05 -> unstable-2023-02-03
Date: Sat, 18 Feb 2023 19:04:36 +0000
Message-ID: <215847.rc1111092599@nixpkgs.nixlore.dev>
In-Reply-To: <215847.patch.98e5666672a0@nixpkgs.nixlore.dev>
References: <215847@nixpkgs.nixlore.dev> <215847.patch.98e5666672a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215847#discussion_r1111092599
X-GitHub-Login: SuperSandro2000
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

I think it would be easier to just rely on PATH. Also rebuilding the package to just change the wrapper is rather wasteful.
