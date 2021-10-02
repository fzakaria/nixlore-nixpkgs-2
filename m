From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkraken: init at 1.1.6, nixos/gkraken: init
Date: Sat, 02 Oct 2021 18:52:17 +0000
Message-ID: <140309.rc720715206@nixpkgs.nixlore.dev>
In-Reply-To: <140309.patch.3d45f134ee89@nixpkgs.nixlore.dev>
References: <140309@nixpkgs.nixlore.dev> <140309.patch.3d45f134ee89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140309#discussion_r720715206
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gkraken/default.nix b/pkgs/tools/system/gkraken/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/udev/rules.d
> +    udev_start=$(expr $(grep -n "_UDEV_RULE =" $src/gkraken/interactor/udev_interactor.py | cut -d':' -f1) + 1)
> +    udev_end=$(expr $(grep -n "^'''" $src/gkraken/interactor/udev_interactor.py | cut -d':' -f1) - 1)
> +    sed -n "''${udev_start},''${udev_end}p" $src/gkraken/interactor/udev_interactor.py > $out/lib/udev/rules.d/60-gkraken.rules
> +  '';

The udev files are [in a string inside one of the Python files](https://gitlab.com/leinardi/gkraken/-/blob/8c8e19c598fe3f299dcb95d382d78ac594ce37f6/gkraken/interactor/udev_interactor.py#L25-39). There's no option to print them, just to install/uninstall them under `/lib/udev/rules.d/60-gkraken.rules`. I didn't want to manually copy-paste them into the code & echo them out incase the rules ever change.

Please suggest better ideas for extracting them if you have any!
