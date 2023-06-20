From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynein: init at 0.2.1
Date: Tue, 20 Jun 2023 15:38:50 +0000
Message-ID: <238762.rc1235457382@nixpkgs.nixlore.dev>
In-Reply-To: <238762.rc1235411196@nixpkgs.nixlore.dev>
References: <238762@nixpkgs.nixlore.dev> <238762.rc1235411196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238762#discussion_r1235457382
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/dynein/default.nix b/pkgs/development/tools/database/dynein/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  preBuild = ''
> +    export OPENSSL_DIR=${lib.getDev openssl}
> +    export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
> +  '';
> +
> +  # Tests are long to compile
> +  doCheck = false;

The test even fail when just enabling them :(
![image](https://github.com/NixOS/nixpkgs/assets/80165193/2e00ed35-9c7b-412e-ad58-7896d9776b71)
