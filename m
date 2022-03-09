From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Wed, 09 Mar 2022 15:59:38 +0000
Message-ID: <163352.rc822813019@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822813019
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      --add-flags "-jar $BASEDIR/${pname}.jar" \
> +      --set _JAVA_AWT_WM_NONREPARENTING 1 \
> +      --set AWT_TOOLKIT MToolkit
> +
> +    mkdir -p $out/share/pixmaps
> +    unzip -j lib/ppgd-icones-4.0.jar icones/rfb64.png -d $out/share/pixmaps
> +
> +    install -Dm644 ${desktopItem}/share/applications/irpf.desktop $out/share/applications/irpf.desktop

You can also use copyDesktopItems as used in https://github.com/NixOS/nixpkgs/blob/12d3b345c960458f62b77134b2ca1da5268277c9/pkgs/development/tools/mars-mips/default.nix
