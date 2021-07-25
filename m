From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logisim: create desktop entry
Date: Sun, 25 Jul 2021 09:49:22 +0000
Message-ID: <131450.rc676118137@nixpkgs.nixlore.dev>
In-Reply-To: <131450.patch.265683e60ddd@nixpkgs.nixlore.dev>
References: <131450@nixpkgs.nixlore.dev> <131450.patch.265683e60ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131450#discussion_r676118137
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/logisim/default.nix b/pkgs/applications/science/logic/logisim/default.nix
> @@ -11,17 +11,41 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # Create icons
> +    unzip $src "resources/logisim/img/*"
> +    for size in 16 20 24 48 64 128
> +    do
> +      ICON="$out/share/icons/hicolor/''${size}x''${size}/apps"
> +      mkdir -p $ICON
> +      cp "./resources/logisim/img/logisim-icon-$size.png" $ICON/logisim.png

```suggestion
      install -D "./resources/logisim/img/logisim-icon-$size.png" "$out/share/icons/hicolor/''${size}x''${size}/apps/logisim.png"
```
