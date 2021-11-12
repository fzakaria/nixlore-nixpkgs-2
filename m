From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: init at 1.8.8
Date: Fri, 12 Nov 2021 17:32:40 +0000
Message-ID: <145637.rc748466746@nixpkgs.nixlore.dev>
In-Reply-To: <145637.rc748419653@nixpkgs.nixlore.dev>
References: <145637@nixpkgs.nixlore.dev> <145637.rc748419653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145637#discussion_r748466746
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

Yeah, in fact I saw that using that would work, but was not sure how to apply this to a Python project. Going to try it.
