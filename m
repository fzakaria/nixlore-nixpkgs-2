From: "Intuinewin" <Intuinewin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfilezilla: 0.41.0 -> 0.45.0; filezilla: 3.63.1 -> 3.66.4
Date: Tue, 02 Jan 2024 20:21:04 +0000
Message-ID: <231828.rc1439788690@nixpkgs.nixlore.dev>
In-Reply-To: <231828.rc1439351387@nixpkgs.nixlore.dev>
References: <231828@nixpkgs.nixlore.dev> <231828.rc1439351387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231828#discussion_r1439788690
X-GitHub-Login: Intuinewin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfilezilla/default.nix b/pkgs/development/libraries/libfilezilla/default.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
>      description = "A modern C++ library, offering some basic functionality to build high-performing, platform-independent programs";
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ pSub ];
> -    platforms = platforms.unix;
> +    # darwin requires apple_sdk >= 10.13
> +    platforms = lib.platforms.linux;

Indeed, the lib now works but I'm still trying to compile filezilla on macos
