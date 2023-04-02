From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.qtsystems: init at unstable-2019-01-03
Date: Sun, 02 Apr 2023 09:07:27 +0000
Message-ID: <214179.rc1155271754@nixpkgs.nixlore.dev>
In-Reply-To: <214179.rc1155213544@nixpkgs.nixlore.dev>
References: <214179@nixpkgs.nixlore.dev> <214179.rc1155213544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214179#discussion_r1155271754
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtsystems.nix b/pkgs/development/libraries/qt-5/modules/qtsystems.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    wrapQtApp $bin/bin/servicefw
> +  '';
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ OPNA2608 ];

`meta` attributes are set by `qtModule`, the majority of Qt modules don't even have a custom `meta`.

https://github.com/NixOS/nixpkgs/blob/884e3b68be02ff9d61a042bc9bd9dd2a358f95da/pkgs/development/libraries/qt-5/qtModule.nix#L70-L76

I'm just overriding `meta.maintainers` because this evidently isn't a commonly-used & updated module, and it will be used by afew packages I'm working on adding down the line.
