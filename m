From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: update, switch to qt6, clean up, etc
Date: Wed, 10 May 2023 09:12:33 +0000
Message-ID: <228872.rc1189598729@nixpkgs.nixlore.dev>
In-Reply-To: <228872.patch.f08af5a3d41e@nixpkgs.nixlore.dev>
References: <228872@nixpkgs.nixlore.dev> <228872.patch.f08af5a3d41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228872#discussion_r1189598729
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
> @@ -57,71 +64,82 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DYUZU_ENABLE_LTO=ON"
>  
> +    # build with qt6
> +    "-DENABLE_QT6=ON"
>      "-DENABLE_QT_TRANSLATION=ON"
> +
> +    # use system libraries
> +    "-DYUZU_USE_EXTERNAL_SDL2=OFF"

Shouldn't this be ON if we want to use the system libraries?

EDIT: no. Apparently `USE_EXTERNAL_SDL2` makes it compile its own SDL2 rather than using precompiled SDL2 binaries :upside_down_face:
