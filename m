From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring: 105.0.1-1486-g8581792 -> 106.0
Date: Fri, 09 Dec 2022 17:19:40 +0000
Message-ID: <205214.rc1044663212@nixpkgs.nixlore.dev>
In-Reply-To: <205214.rc1044243048@nixpkgs.nixlore.dev>
References: <205214@nixpkgs.nixlore.dev> <205214.rc1044243048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205214#discussion_r1044663212
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
> @@ -68,41 +56,37 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      homepage = "https://springrts.com/";
>      description = "A powerful real-time strategy (RTS) game engine";
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ qknight domenkozar sorki ];
> -    platforms = [ "i686-linux" "x86_64-linux" ];
> +    platforms = platforms.unix;
> +    broken = with stdenv.hostPlatform; !isx86 || isDarwin;

The game does support other platforms though, and I was hoping that someone with Darwin or ARM expertise would fix this later.

But ok, I will revert back on how it was (BTW, this does not build in `aarch64-linux` yet).
