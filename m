From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: 8.2.0 -> 8.2.1, refactor
Date: Fri, 12 May 2023 12:57:57 +0000
Message-ID: <231195.rc1192336328@nixpkgs.nixlore.dev>
In-Reply-To: <231195.patch.575d8becd428@nixpkgs.nixlore.dev>
References: <231195@nixpkgs.nixlore.dev> <231195.patch.575d8becd428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231195#discussion_r1192336328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/8.nix b/pkgs/applications/networking/cisco-packet-tracer/8.nix
> @@ -21,106 +22,96 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "$out/opt/pt/bin"
> +
> +    install -D $out/opt/pt/art/app.png $out/share/icons/hicolor/128x128/apps/ciscoPacketTracer8.png
> +
> +    rm $out/opt/pt/bin/libQt5* -f
> +
> +    # Keep source archive cached, to avoid re-downloading
> +    ln -s $src $out/usr/share/

This is a hack, if you want to keep source archives set keep-build (IIRC) to true instead.
