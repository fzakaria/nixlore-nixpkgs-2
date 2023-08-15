From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tidal-hifi: 5.5.0 -> 5.6.0
Date: Tue, 15 Aug 2023 17:18:18 +0000
Message-ID: <249018.rc1294896679@nixpkgs.nixlore.dev>
In-Reply-To: <249018.rc1294553849@nixpkgs.nixlore.dev>
References: <249018@nixpkgs.nixlore.dev> <249018.rc1294553849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249018#discussion_r1294896679
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
> @@ -105,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postFixup = ''
>      makeWrapper $out/opt/tidal-hifi/tidal-hifi $out/bin/tidal-hifi \
>        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \

https://github.com/NixOS/nixpkgs/pull/147557/files#diff-529f06001d6ab670069fcd059f49af31bb24ae715dc6eeac3149f5f5e0d939c7R548
