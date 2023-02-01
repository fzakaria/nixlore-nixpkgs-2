From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-terminal: init at 5.4.34
Date: Wed, 01 Feb 2023 05:43:01 +0000
Message-ID: <213894.rc1092786362@nixpkgs.nixlore.dev>
In-Reply-To: <213894.rc1092738014@nixpkgs.nixlore.dev>
References: <213894@nixpkgs.nixlore.dev> <213894.rc1092738014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213894#discussion_r1092786362
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-terminal/default.nix b/pkgs/desktops/deepin/apps/deepin-terminal/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    lxqt.lxqt-build-tools
> +    gtest
> +  ];
> +
> +  qtWrapperArgs = [
> +    "--prefix QT_PLUGIN_PATH : ${qt5integration}/${qtbase.qtPluginPrefix}"
> +    "--prefix QT_QPA_PLATFORM_PLUGIN_PATH : ${qt5platform-plugins}/${qtbase.qtPluginPrefix}"
> +  ];

qt5integration must be placed before qtsvg in QT_PLUGIN_PATH, otherwise many svg images cannot be loaded normally

Add qt5platform-plugins to buildInputs is working
