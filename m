From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: fix wayland flags in package
Date: Sun, 30 Jul 2023 03:45:42 +0000
Message-ID: <245947.rc1278502307@nixpkgs.nixlore.dev>
In-Reply-To: <245947.rc1278438244@nixpkgs.nixlore.dev>
References: <245947@nixpkgs.nixlore.dev> <245947.rc1278438244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245947#discussion_r1278502307
X-GitHub-Login: 9p4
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

Part of the problem was that the desktop file referenced the application directly without the Wayland flags. I'll look into making the desktop file work with the wrapper, but since the flags rely on Bash variable expansion to function, I can't just embed the flag code in the desktop file.

Additionally, I do not think it's possible for the package to reference itself (correct me if I'm wrong) for the desktop file to refer to the wrapper script.

Finally, I think it's fine for the desktop file to only work if the package is installed into the path. To keep the scripts simple, I *think* it's fine to assume that the .desktop file will only be used if the package is in the path.
