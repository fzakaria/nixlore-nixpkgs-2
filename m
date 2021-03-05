From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 05 Mar 2021 17:13:06 +0000
Message-ID: <115121.rc588486229@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc587944651@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc587944651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r588486229
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -147,18 +152,25 @@ stdenv.mkDerivation rec {
> [...]
> +      install -vDm 644 "build/gtk2_ardour/ardour6.desktop" \
> +        -t "$out/share/applications"
> +      for size in 16 22 32 48 256 512; do
> +        install -vDm 644 "gtk2_ardour/resources/Ardour-icon_''${size}px.png" \
> +          "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour6.png"
> +      done
> +      install -vDm 644 "ardour.1"* -t "$out/share/man/man1"
> +    '';

Thanks! I'd forgotten you could concatenate strings with `+`.
