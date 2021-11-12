From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: init at 1.8.8
Date: Fri, 12 Nov 2021 18:38:54 +0000
Message-ID: <145637.rc748508350@nixpkgs.nixlore.dev>
In-Reply-To: <145637.rc748419653@nixpkgs.nixlore.dev>
References: <145637@nixpkgs.nixlore.dev> <145637.rc748419653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145637#discussion_r748508350
X-GitHub-Login: WolfangAukang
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

Ah ok, that's clear.

I did it with another approach, which was, using `qt5.wrapQtAppsHook`, instead of setting that on the `all-packages.nix` file. The issue was because I found the package on Pypi, so I changed from `fetchFromGitHub` to `fetchPypi` and wasn't able to build it. But besides that, it follows the same idea you specify.
