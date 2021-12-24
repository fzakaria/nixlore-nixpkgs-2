From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Fri, 24 Dec 2021 18:30:02 +0000
Message-ID: <148550.rc775065306@nixpkgs.nixlore.dev>
In-Reply-To: <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r775065306
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -136,24 +129,28 @@ stdenv.mkDerivation rec {
> [...]
> -      ++ lib.optionals cudaSupport [ unfree ];
> +    license = with licenses; [ gpl2Plus ];
>      platforms = [ "x86_64-linux" "x86_64-darwin" ];
>      maintainers = with maintainers; [ goibhniu veprbl ];
>    };
> +};
> +in
> +symlinkJoin {

Looks like a misuse of `symlinkJoin`
