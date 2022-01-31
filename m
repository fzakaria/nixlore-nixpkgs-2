From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Mon, 31 Jan 2022 20:03:19 +0000
Message-ID: <147557.rc796021149@nixpkgs.nixlore.dev>
In-Reply-To: <147557.rc796006350@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.rc796006350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r796021149
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -80,6 +80,7 @@ stdenv.mkDerivation rec {
>  
>      wrapProgram $out/opt/${binaryName}/${binaryName} \
>          "''${gappsWrapperArgs[@]}" \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}" \

Unfortunately `wrapGAppsHook` is AFAIK (and I lack knowledge in that area) only intended for GNOME applications (does a lot more). But I think it's often also used for GTK applications in general so that's probably why it's used for some Electron apps. It'd probably be a good idea to investigate if it's usage is appropriate for Chromium/Electron or not and use a consistent approach - but that deserves a dedicated issue.

Anyway, the implementation, for reference:

https://github.com/NixOS/nixpkgs/blob/55ec2d9e58c9975a427633494fc471111a9b41c6/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L46
