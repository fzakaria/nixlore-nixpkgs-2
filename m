From: "babeuh" <babeuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiviewer-for-f1: init at 1.24.1
Date: Thu, 13 Jul 2023 22:16:47 +0000
Message-ID: <243291.rc1263099783@nixpkgs.nixlore.dev>
In-Reply-To: <243291.rc1263059445@nixpkgs.nixlore.dev>
References: <243291@nixpkgs.nixlore.dev> <243291.rc1263059445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243291#discussion_r1263099783
X-GitHub-Login: babeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share
> +    mv -t $out/share usr/share/* usr/lib/multiviewer-for-f1
> +
> +    makeWrapper $out/share/multiviewer-for-f1/"MultiViewer for F1" $out/bin/multiviewer-for-f1 \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libudev0-shim ] }:$out/share/\"Multiviewer for F1\""

Sadly I have not been able to, the app crashes without it and changing rpath works for all the other libraries but for some reason I can't seem to do the same with `libudev0-shim` 

I've been looking through other packages that use `libudev0-shim` but they all seem to either use an FHS env (but I don't think that would be good solution) or `LD_LIBRARY_PATH`
