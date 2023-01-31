From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: wayland screen sharing support
Date: Tue, 31 Jan 2023 04:12:24 +0000
Message-ID: <211859.rc1091431305@nixpkgs.nixlore.dev>
In-Reply-To: <211859.patch.f01782a64707@nixpkgs.nixlore.dev>
References: <211859@nixpkgs.nixlore.dev> <211859.patch.f01782a64707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211859#discussion_r1091431305
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -114,9 +118,9 @@ stdenv.mkDerivation rec {
>      makeWrapper $out/opt/ArmCord/armcord $out/bin/armcord \
>        "''${gappsWrapperArgs[@]}" \
>        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=UseOzonePlatform --enable-features=WebRTCPipeWireCapturer }}" \

space before `}}` is needed after the `wrapGAppsHook` was added I am not sure why but the space fixed it.
