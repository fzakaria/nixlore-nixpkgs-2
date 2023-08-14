From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5: pass FCITX_ADDON_DIRS to fcitx5-qt via configtool
Date: Mon, 14 Aug 2023 08:19:24 +0000
Message-ID: <246319.rc1293144401@nixpkgs.nixlore.dev>
In-Reply-To: <246319.rc1293134575@nixpkgs.nixlore.dev>
References: <246319@nixpkgs.nixlore.dev> <246319.rc1293134575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246319#discussion_r1293144401
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -12,7 +20,12 @@ symlinkJoin {
>        --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
>        --suffix XDG_DATA_DIRS : "$out/share" \
>        --suffix PATH : "$out/bin" \
> -      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath (lib.flatten (map (x: x.extraLdLibraries or []) addons))}
> +      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath (lib.flatten (map (x: x.extraLdLibraries or []) addons))}"
> +
> +    ${lib.optionalString (fcitx5-configtool != null)''

`pkgs.fcitx5-with-addons.override { fcitx5-configtool = null; }`

I can override the package to disable the configtool.
