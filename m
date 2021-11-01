From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.libretro-snes9x: init at 1.60.0.29
Date: Mon, 01 Nov 2021 00:01:54 +0000
Message-ID: <143891.rc739895876@nixpkgs.nixlore.dev>
In-Reply-To: <143891.rc739873257@nixpkgs.nixlore.dev>
References: <143891@nixpkgs.nixlore.dev> <143891.rc739873257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143891#discussion_r739895876
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/build-kodi-binary-addon.nix b/pkgs/applications/video/kodi/build-kodi-binary-addon.nix
> @@ -28,7 +29,10 @@ toKodiAddon (stdenv.mkDerivation ({
>      runHook preInstall
>  
>      make install
> -    ln -s $out/lib/addons/${n}/${n}.so.${version} $out${addonDir}/${n}/${n}.so.${version}
> +
> +    test -f $out/lib/addons/${n}/${n}.so && ln -s $out/lib/addons/${n}/${n}.so $out${addonDir}/${n}/${n}.so || true
> +    test -f $out/lib/addons/${n}/${n}.so.${version} && ln -s $out/lib/addons/${n}/${n}.so.${version} $out${addonDir}/${n}/${n}.so.${version} || true

Changed as requested.
