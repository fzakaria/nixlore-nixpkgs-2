From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqtgraph: 0.12.1 -> 0.12.2 and enable tests
Date: Mon, 19 Jul 2021 12:38:56 +0000
Message-ID: <130560.rc672259235@nixpkgs.nixlore.dev>
In-Reply-To: <130560.patch.e6723a40b1de@nixpkgs.nixlore.dev>
References: <130560@nixpkgs.nixlore.dev> <130560.patch.e6723a40b1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130560#discussion_r672259235
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
> @@ -1,26 +1,58 @@
> [...]
> +  checkInputs = [ pytestCheckHook ];
>  
> -  doCheck = false;  # tries to create windows (QApps) on collection, which fails (probably due to no display)
> +  checkPhase = ''
> +    export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
> +    export QT_QPA_PLATFORM=offscreen
> +    export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
> +    export FONTCONFIG_FILE=${fontsConf}

If you are using `pytestCheckHook` these should be set in `preCheck`.
