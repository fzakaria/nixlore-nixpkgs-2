From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: fix wayland flags in package
Date: Sun, 30 Jul 2023 03:54:23 +0000
Message-ID: <245947.rc1278504779@nixpkgs.nixlore.dev>
In-Reply-To: <245947.rc1278438440@nixpkgs.nixlore.dev>
References: <245947@nixpkgs.nixlore.dev> <245947.rc1278438440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245947#discussion_r1278504779
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
> @@ -18,39 +15,32 @@ let
> [...]
> +    mkdir -p $out/share/${pname}
> +    cp -a ${appimageContents}/usr/share/icons $out/share/
> +    install -Dm 644 ${appimageContents}/${pname}.desktop -t $out/share/applications/
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop --replace "AppRun" "${pname}"
> +
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations,UseOzonePlatform}}"

It seems like `ozone-platform-hint` was only added to Electron versions 18+ (and not on version 17.4.10 which is what Session is using (shame))

https://github.com/electron/electron/pull/34937

I could not get native Wayland to work with the hint flag, but it works with the explicit flag. I wonder what your environment is doing that causes this to happen.
