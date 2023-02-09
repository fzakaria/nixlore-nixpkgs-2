From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Thu, 09 Feb 2023 00:11:11 +0000
Message-ID: <208446.rc1100819309@nixpkgs.nixlore.dev>
In-Reply-To: <208446.patch.160c69b8d313@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev> <208446.patch.160c69b8d313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#discussion_r1100819309
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
> @@ -1,69 +1,111 @@
> [...]
> +    ++ lib.optionals rLibrary [ "-DR_LIB=ON" ];
>  
> +  preConfigure = lib.optionals rLibrary ''
> +    substituteInPlace cmake/RPackageInstall.cmake.in --replace "CMD INSTALL" "CMD INSTALL -l $out/library"
> +    export R_LIBS_SITE="$R_LIBS_SITE''${R_LIBS_SITE:+:}$out/library"
> +  '';
> +
> +  # tests are expected to fail if rLibrary is enabled

This comment is better next to the assertion, and would be good to expand it a bit and say why it's expected.
