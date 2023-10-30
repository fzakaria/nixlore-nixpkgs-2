From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: 23.7.1.1215-1 -> 23.9.1.962-1
Date: Mon, 30 Oct 2023 00:03:58 +0000
Message-ID: <249159.rc1375553892@nixpkgs.nixlore.dev>
In-Reply-To: <249159.patch.82d14369fd77@nixpkgs.nixlore.dev>
References: <249159@nixpkgs.nixlore.dev> <249159.patch.82d14369fd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249159#discussion_r1375553892
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -118,15 +142,20 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      cp $TMP/ya/{usr/share,opt} $out/ -R
> -    substituteInPlace $out/share/applications/yandex-browser-beta.desktop --replace /usr/ $out/
> -    ln -sf $out/opt/yandex/browser-beta/yandex_browser $out/bin/yandex-browser
> -    ln -sf $out/opt/yandex/browser-beta/yandex_browser $out/bin/yandex-browser-beta
> +    cp $out/share/applications/yandex-browser${app}.desktop $out/share/applications/${pname}.desktop || true
> +    rm -f $out/share/applications/yandex-browser.desktop

yandex-browser-beta also has a dangling `yandex-browser` symlink in `/opt/yandex/browser-beta`, it isn't exposed to the end user so it's probably fine though
