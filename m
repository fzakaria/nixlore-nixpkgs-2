From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: hardcode jdk paths and use latest jdk by default
Date: Tue, 22 Jun 2021 00:36:06 +0000
Message-ID: <127456.rc655794457@nixpkgs.nixlore.dev>
In-Reply-To: <127456.patch.3fd510878006@nixpkgs.nixlore.dev>
References: <127456@nixpkgs.nixlore.dev> <127456.patch.3fd510878006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127456#discussion_r655794457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -23,7 +34,7 @@ in mkDerivation rec {
>      install -Dm755 ../application/package/linux/multimc.desktop $out/share/applications/multimc.desktop
>  
>      # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
> -    wrapProgram $out/bin/multimc --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} --prefix PATH : ${jdk}/bin/:${xorg.xrandr}/bin/
> +    wrapProgram $out/bin/multimc --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} --prefix PATH : ${xorg.xrandr}/bin/

```suggestion
    wrapProgram $out/bin/multimc --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]}
```
