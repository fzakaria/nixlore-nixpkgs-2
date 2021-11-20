From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 19:49:21 +0000
Message-ID: <146714.rc753708029@nixpkgs.nixlore.dev>
In-Reply-To: <146714.rc753707918@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.rc753707918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753708029
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
> @@ -110,5 +110,8 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      platforms = platforms.all;
>      maintainers = with maintainers; [ MP2E edwtjo matthewbauer kolbycrouch thiagokokada ];
> +    # FIXME: exits with error on macOS:
> +    # No Info.plist file in application bundle or no NSPrincipalClass in the Info.plist file, exiting
> +    broken = stdenv.isDarwin;

Yeah, this is my idea.

BTW, it is already broken on `master`, because Wayland is Linux-only (so it propagates its `broken` state).
