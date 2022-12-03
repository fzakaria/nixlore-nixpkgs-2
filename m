From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.6 -> 5.7.8
Date: Sat, 03 Dec 2022 11:07:54 +0000
Message-ID: <201087.rc1038764071@nixpkgs.nixlore.dev>
In-Reply-To: <201087.rc1032812249@nixpkgs.nixlore.dev>
References: <201087@nixpkgs.nixlore.dev> <201087.rc1032812249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201087#discussion_r1038764071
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

That's weird. I also get this message, but translations can now be selected from the drop down menu in the settings window (I double checked that I don't have them in `~/.local/share/iaito/translations`).

![image](https://user-images.githubusercontent.com/22211000/205437820-3de829cf-cad9-47ae-a188-51ffc5163cd8.png)
