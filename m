From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: init at 1.8.8
Date: Fri, 12 Nov 2021 16:23:53 +0000
Message-ID: <145637.rc748419653@nixpkgs.nixlore.dev>
In-Reply-To: <145637.patch.14b8c98e78eb@nixpkgs.nixlore.dev>
References: <145637@nixpkgs.nixlore.dev> <145637.patch.14b8c98e78eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145637#discussion_r748419653
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 $out/${python.sitePackages}/rare/resources/images/Rare.png -t $out/share/pixmaps/
> +
> +    # Solves "qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in "" "
> +    wrapProgram $out/bin/rare \
> +      --prefix QT_QPA_PLATFORM_PLUGIN_PATH : ${qt5.qtbase.bin}/lib/qt-*/plugins/platforms

Sounds like something `wrapQtAppsHook` would solve, check [pkgs/applications/video/corrscope/default.nix](https://github.com/NixOS/nixpkgs/blob/72b193e7c11684e0f0d09f88efcc268b6661f874/pkgs/applications/video/corrscope/default.nix) for an example that integrates with python's wrapping.
