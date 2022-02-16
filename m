From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi: libs to enable wayland native
Date: Wed, 16 Feb 2022 21:35:30 +0000
Message-ID: <160234.rc808473316@nixpkgs.nixlore.dev>
In-Reply-To: <160234.patch.2da07afb00ee@nixpkgs.nixlore.dev>
References: <160234@nixpkgs.nixlore.dev> <160234.patch.2da07afb00ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160234#discussion_r808473316
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -87,6 +88,7 @@ in stdenv.mkDerivation rec {
>      done
>      wrapProgram "$out/bin/vivaldi" \
>        --add-flags ${lib.escapeShellArg commandLineArgs} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}" \

ozone is enabled by default starting with 93.0.4530.5 so this flag isn't needed
https://www.reddit.com/r/swaywm/comments/nswd6w/ozonex11_is_now_the_default_in_chrome_unstable/

it could also be removed from other chromium-based program wrappers.
