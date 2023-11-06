From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatall: init at 1.54.83
Date: Mon, 06 Nov 2023 08:16:06 +0000
Message-ID: <254797.rc1382912044@nixpkgs.nixlore.dev>
In-Reply-To: <254797.patch.d97d10ed42c8@nixpkgs.nixlore.dev>
References: <254797@nixpkgs.nixlore.dev> <254797.patch.d97d10ed42c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254797#discussion_r1382912044
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatall/package.nix b/pkgs/by-name/ch/chatall/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +    mkdir -p $out/share/lib/chatall
> +    cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/lib/chatall
> +
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    icotool -x -i 1 -o $out/share/icons/hicolor/256x256/apps/chatall.png src/assets/icon.ico
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/chatall \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/chatall \
```
