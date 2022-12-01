From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.6 -> 5.7.8
Date: Thu, 01 Dec 2022 19:21:29 +0000
Message-ID: <201087.rc1037482633@nixpkgs.nixlore.dev>
In-Reply-To: <201087.rc1032812249@nixpkgs.nixlore.dev>
References: <201087@nixpkgs.nixlore.dev> <201087.rc1032812249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201087#discussion_r1037482633
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -9,60 +9,77 @@
> [...]
> -    install -m644 -Dt $out/share/pixmaps $src/src/img/iaito-o.svg
> +    install -m644 -Dt $out/share/metainfo ../org.radare.iaito.appdata.xml
> +    install -m644 -Dt $out/share/applications ../org.radare.iaito.desktop
> +    install -m644 -Dt $out/share/pixmaps ../img/iaito-o.svg
> +
> +    pushd ../../../iaito-translations
> +    make install PREFIX=$out -j$NIX_BUILD_CORES
> +    popd

Should work now. I guess it loaded them from `~/.local/share/iaito/translations` which I had installed when I was testing it out.
