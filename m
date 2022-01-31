From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Mon, 31 Jan 2022 20:06:26 +0000
Message-ID: <147557.rc796023360@nixpkgs.nixlore.dev>
In-Reply-To: <147557.rc796007091@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.rc796007091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r796023360
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -183,7 +183,8 @@ in stdenv.mkDerivation {
>      mkdir -p "$out/bin"
>  
>      eval makeWrapper "${browserBinary}" "$out/bin/chromium" \
> -      --add-flags ${escapeShellArg (escapeShellArg commandLineArgs)}
> +      --add-flags ${escapeShellArg (escapeShellArg commandLineArgs)} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"

We shouldn't use `commandLineArgs` itself as that isn't extendable (we could only set a default which is probably not how it should be - also has some advantages though) but we could use the same `escapeShellArg` based approach.
