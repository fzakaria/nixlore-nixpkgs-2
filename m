From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 06 Dec 2021 02:46:46 +0000
Message-ID: <95831.rc762669801@nixpkgs.nixlore.dev>
In-Reply-To: <95831.rc496287754@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.rc496287754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r762669801
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,146 @@
> [...]
> +      pushd dependencies/common
> +      ${R}/bin/R CMD build -d --no-build-vignettes rsconnect
> +      popd
> +    '';
> +
> +  enableParallelBuilding = true;
> +
> +  cmakeFlags = [ "-DRSTUDIO_TARGET=Server" "-DQT_QMAKE_EXECUTABLE=$NIX_QT5_TMP/bin/qmake" ];

this has been changed in default.nix so I changed it here
