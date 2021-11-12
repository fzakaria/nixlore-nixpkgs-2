From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: init at 1.8.8
Date: Fri, 12 Nov 2021 18:01:29 +0000
Message-ID: <145637.rc748486511@nixpkgs.nixlore.dev>
In-Reply-To: <145637.rc748419653@nixpkgs.nixlore.dev>
References: <145637@nixpkgs.nixlore.dev> <145637.rc748419653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145637#discussion_r748486511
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

[0001-Refactor.patch.txt](https://github.com/NixOS/nixpkgs/files/7529515/0001-Refactor.patch.txt)
![Bildschirmfoto_2021-11-12_18-59-20](https://user-images.githubusercontent.com/23431373/141513460-3c1ba0b4-8c15-4d32-b990-b7faaa9d95f7.png)
