From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: add darwin app bundle
Date: Wed, 02 Feb 2022 06:06:31 +0000
Message-ID: <152385.rc797298232@nixpkgs.nixlore.dev>
In-Reply-To: <152385.patch.41366883957d@nixpkgs.nixlore.dev>
References: <152385@nixpkgs.nixlore.dev> <152385.patch.41366883957d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152385#discussion_r797298232
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -53,6 +68,9 @@ mkDerivation rec {
>        --prefix LD_LIBRARY_PATH ":" "${xorg.libXcursor}/lib" \
>        --prefix QT_XKB_CONFIG_ROOT ":" "${xorg.xkeyboardconfig}/share/X11/xkb" \
>        --set RIPCORD_ALLOW_UPDATES 0
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    mkdir -p $out/Applications
> +    cp -r $src/Ripcord.app $out/Applications/

```suggestion
    cp -r $src/Ripcord.app $out/Applications/
  '' + ''
```
