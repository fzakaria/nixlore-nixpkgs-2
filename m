From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 05 Dec 2021 05:00:20 +0000
Message-ID: <136107.rc762510921@nixpkgs.nixlore.dev>
In-Reply-To: <136107.patch.fd2e78d14702@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.patch.fd2e78d14702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r762510921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
> @@ -39,4 +39,8 @@ qtModule {
>    NIX_CFLAGS_COMPILE = lib.optional stdenv.isDarwin ''-DNIXPKGS_QMLIMPORTSCANNER="${qtdeclarative.dev}/bin/qmlimportscanner"'';
>  
>    setupHook = ../hooks/qttools-setup-hook.sh;
> -}
> +} // lib.optionalAttrs stdenv.hostPlatform.isStatic {
> +  preConfigure = ''
> +    NIX_LDFLAGS+=" -lXdmcp -lXau -lexpat -lbz2"
> +  '';

Since we are rebuilding everything anyway we can also inline this.
