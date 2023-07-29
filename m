From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: fix wayland flags in package
Date: Sat, 29 Jul 2023 21:45:37 +0000
Message-ID: <245947.rc1278438244@nixpkgs.nixlore.dev>
In-Reply-To: <245947.patch.89182cd21193@nixpkgs.nixlore.dev>
References: <245947@nixpkgs.nixlore.dev> <245947.patch.89182cd21193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245947#discussion_r1278438244
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
> @@ -18,39 +15,32 @@ let
> [...]
>  
> -    wrapProgram $out/bin/session-desktop \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +    mkdir -p $out/share/${pname}
> +    cp -a ${appimageContents}/usr/share/icons $out/share/
> +    install -Dm 644 ${appimageContents}/${pname}.desktop -t $out/share/applications/
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop --replace "AppRun" "${pname}"

I think I woud like to keep the old desktop item as it feels more declarative and uses the full path. Compared to the upstream item that relies on the environment.

However I think it is a good idea to use the icons directly from the upstream and it would be nice if you could make that work with the current desktop item :)
