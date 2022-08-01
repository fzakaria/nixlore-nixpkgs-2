From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Mon, 01 Aug 2022 22:54:44 +0000
Message-ID: <184625.rc934977892@nixpkgs.nixlore.dev>
In-Reply-To: <184625.rc934970341@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.rc934970341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r934977892
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -1,61 +1,65 @@
> [...]
> -    install -Dm755 build/iaito $out/bin/iaito
> -    install -Dm644 $src/src/org.radare.iaito.appdata.xml $out/share/metainfo/org.radare.iaito.appdata.xml
> -    install -Dm644 $src/src/org.radare.iaito.desktop $out/share/applications/org.radare.iaito.desktop
> -    install -Dm644 $src/src/img/iaito-o.svg $out/share/pixmaps/iaito-o.svg
> +    install -m755 -Dt $out/bin iaito
> +    install -m644 -Dt $out/share/applications $src/src/org.radare.iaito.desktop
> +    install -m644 -Dt $out/share/pixmaps $src/src/img/iaito-o.svg
> +    install -m644 -Dt $out/share/metainfo $src/src/org.radare.iaito.appdata.xml

I've decided to use the `-t` flag so that I don't have to specify file names twice.
