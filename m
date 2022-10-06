From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Thu, 06 Oct 2022 04:52:27 +0000
Message-ID: <186689.rc988548902@nixpkgs.nixlore.dev>
In-Reply-To: <186689.patch.b5f31454a36d@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.patch.b5f31454a36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r988548902
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -12,8 +12,31 @@ qtModule {
> [...]
>      export LD_LIBRARY_PATH="$PWD/build/lib''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
>    '';
> +  cmakeFlags = [
> +    "-DQT6_INSTALL_PREFIX=${placeholder "out"}"
> +    "-DQT_INSTALL_PREFIX=${placeholder "out"}"
> +  ];
> +  postPatch = ''
> +    # TODO: Remove after 6.4

- [x] Need to check these can be safely dropped now
