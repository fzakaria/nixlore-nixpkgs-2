From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-mainline: 482 -> 517 && yuzu-ea: init at 1377
Date: Wed, 27 Jan 2021 01:06:18 +0000
Message-ID: <110810.rc564947319@nixpkgs.nixlore.dev>
In-Reply-To: <110810.rc564063894@nixpkgs.nixlore.dev>
References: <110810@nixpkgs.nixlore.dev> <110810.rc564063894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110810#discussion_r564947319
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/base.nix b/pkgs/misc/emulators/yuzu/base.nix
> @@ -0,0 +1,66 @@
> [...]
> +    libusb1
> +    ffmpeg
> +  ];
> +
> +  cmakeFlags = [ "-DENABLE_QT_TRANSLATION=ON" "-DYUZU_USE_QT_WEB_ENGINE=ON" "-DUSE_DISCORD_PRESENCE=ON" ];
> +
> +  # Trick the configure system. This prevents a check for submodule directories.
> +  preConfigure = "rm -f .gitmodules";

The `-f` flag here is required, as some branches (early-access here) do not have `.gitmodules` present. Without the `-f` flag, this would cause `rm` to fail.
