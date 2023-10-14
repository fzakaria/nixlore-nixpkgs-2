From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sat, 14 Oct 2023 10:20:16 +0000
Message-ID: <261006.rc1359294430@nixpkgs.nixlore.dev>
In-Reply-To: <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev> <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359294430
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    install -D static/icon.png $out/share/icons/hicolor/scalable/apps/vencorddesktop.png
> +    install -Dm444 ${./vencorddesktop.desktop} $out/share/applications/vencorddesktop.desktop
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/vencorddesktop \
> +      --prefix LD_LIBRARY_PATH : ${libPath} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}" \
> +      --add-flags $out/lib/node_modules/VencordDesktop

You could also try running electron-builder, like what I did [here](https://github.com/NixOS/nixpkgs/blob/638061829e00bfb161e4865803a3766f5d280fc6/pkgs/applications/audio/youtube-music/default.nix#L37-L42) so that it runs the asar instead of from source
