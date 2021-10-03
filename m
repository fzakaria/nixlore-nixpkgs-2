From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkraken: init at 1.1.6, nixos/gkraken: init
Date: Sun, 03 Oct 2021 00:02:16 +0000
Message-ID: <140309.rc720744758@nixpkgs.nixlore.dev>
In-Reply-To: <140309.rc720715206@nixpkgs.nixlore.dev>
References: <140309@nixpkgs.nixlore.dev> <140309.rc720715206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140309#discussion_r720744758
X-GitHub-Login: SuperSandro2000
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

Can we import the file and print out the variable?
