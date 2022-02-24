From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Thu, 24 Feb 2022 23:35:36 +0000
Message-ID: <160462.rc814359647@nixpkgs.nixlore.dev>
In-Reply-To: <160462.patch.451d5403f6f5@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev> <160462.patch.451d5403f6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#discussion_r814359647
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -123,6 +124,7 @@ in stdenv.mkDerivation rec {
>        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ] }"
>        ${customLanguageWrapperArgs}
>        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
> +      --prefix PATH : ${lib.makeBinPath [xdg-utils]}

I think this should be `--suffix` not `--prefix`. I and at least a few others write our own `xdg-open` scripts. When this is `--prefix` we would need to inject our custom `xdg-open` using an overlay and then rebuild all package like this, whereas with `--suffix` we can override at runtime.
