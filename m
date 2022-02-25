From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Fri, 25 Feb 2022 15:52:52 +0000
Message-ID: <160462.rc814882668@nixpkgs.nixlore.dev>
In-Reply-To: <160462.rc814359647@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev> <160462.rc814359647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#discussion_r814882668
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -123,6 +124,7 @@ in stdenv.mkDerivation rec {
>        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ] }"
>        ${customLanguageWrapperArgs}
>        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
> +      --prefix PATH : ${lib.makeBinPath [xdg-utils]}

Sonds good! Didn't think of that, I'll take your word for it.

Just confirmed that it it works all the same for my use-case, so commit pushed!
