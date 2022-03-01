From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Tue, 01 Mar 2022 13:08:45 +0000
Message-ID: <160462.rc816752557@nixpkgs.nixlore.dev>
In-Reply-To: <160462.patch.451d5403f6f5@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev> <160462.patch.451d5403f6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#discussion_r816752557
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -123,6 +124,7 @@ in stdenv.mkDerivation rec {
>        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ] }"
>        ${customLanguageWrapperArgs}
>        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"
> +      --suffix PATH : ${lib.makeBinPath [xdg-utils]}

Run `nixpkgs-fmt`:
```suggestion
      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
```
(Yes, I'm aware the rest of this file isn't formatted but it's good to start somewhere..)
