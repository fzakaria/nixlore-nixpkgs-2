From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Sat, 10 Apr 2021 14:02:50 +0000
Message-ID: <119038.rc611048904@nixpkgs.nixlore.dev>
In-Reply-To: <119038.patch.02b42cf7b4fb@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev> <119038.patch.02b42cf7b4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#discussion_r611048904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      ${desktopItem}/share/applications/*
> +
> +    for n in 16 24 32 48 64 96 128 256; do
> +      size=$n"x"$n
> +      ${imagemagick}/bin/convert $src/desktop/package/linux/icon.png -resize $size bisq.png
> +      install -Dm644 \
> +        -t $out/share/icons/hicolor/$size/apps \
> +        bisq.png

```suggestion
      install -Dm644 -t $out/share/icons/hicolor/$size/apps bisq.png
```
