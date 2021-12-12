From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: unstable-2021-09-08 -> 0.6.14
Date: Sun, 12 Dec 2021 16:11:46 +0000
Message-ID: <150285.rc767295069@nixpkgs.nixlore.dev>
In-Reply-To: <150285.rc767294829@nixpkgs.nixlore.dev>
References: <150285@nixpkgs.nixlore.dev> <150285.rc767294829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150285#discussion_r767295069
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -28,14 +28,30 @@ in mkDerivation rec {
> [...]
> +    install -Dm644 ../launcher/resources/multimc/scalable/launcher.svg $out/share/pixmaps/launcher.svg
> +    install -Dm755 ${desktopItem}/share/applications/multimc.desktop $out/share/applications/multimc.desktop
>  
>      # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
> -    wrapProgram $out/bin/multimc \
> +    wrapProgram $out/bin/DevLauncher \
>        --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} \
>        --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]}

As suggested https://github.com/MultiMC/Launcher/issues/4328#issuecomment-991923874, you can use this flag to specify where to store data. Otherwise, it would attempt to store it in the same directory as the application
