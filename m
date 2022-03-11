From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Fri, 11 Mar 2022 01:43:42 +0000
Message-ID: <163352.rc824320570@nixpkgs.nixlore.dev>
In-Reply-To: <163352.rc822204676@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.rc822204676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r824320570
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --add-flags "-Dswing.aatext=true" \
> +      --add-flags "-jar $BASEDIR/${pname}.jar" \
> +      --set _JAVA_AWT_WM_NONREPARENTING 1 \
> +      --set AWT_TOOLKIT MToolkit
> +
> +    install -Dm644 ${pkgbuild}/irpf.png "$out/share/icons/hicolor/128x128/apps/irpf.png"
> +    install -Dm644 ${pkgbuild}/irpf.desktop $out/share/applications/irpf.desktop
> +    install -Dm644 ${pkgbuild}/Copyright $out/share/licenses/${pname}/Copyright

Hi, I think youre referencing an old version of the pr, currently the png file is being extracted from one of the jar files, the makeDesktopItem is used and the reference to the AUR has been removed (as well as the copyright file)
