From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.gio-qt: enable build docs
Date: Sat, 28 Jan 2023 01:42:57 +0000
Message-ID: <212979.rc1089586180@nixpkgs.nixlore.dev>
In-Reply-To: <212979.rc1089524194@nixpkgs.nixlore.dev>
References: <212979@nixpkgs.nixlore.dev> <212979.rc1089524194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212979#discussion_r1089586180
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/gio-qt/default.nix b/pkgs/desktops/deepin/library/gio-qt/default.nix
> @@ -20,15 +22,23 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-dlY1CTlXywgGZUonBBe3cDwx8h2xXrPY6Ft/D59nlug=";
>    };
>  
> -  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
> +  patchPhase = ''
> +    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
> +    # A workaround is to set QT_PLUGIN_PATH explicitly
> +    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}

Should I use preConfigure ?
