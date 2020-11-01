From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 01 Nov 2020 20:21:35 +0000
Message-ID: <102378.rc515667262@nixpkgs.nixlore.dev>
In-Reply-To: <102378.rc515663979@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.rc515663979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r515667262
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -8,52 +9,70 @@
> [...]
> -      --svn-root-dir=${pkgs.subversion.dev}
> +      --svn-bin-dir=${pkgs.subversion.out}/bin
>    '' + (if !stdenv.isDarwin then "" else ''
>      sed -i -e 's|libpython2.7.dylib|lib/libpython2.7.dylib|' Makefile
>    '');
>  
> -  checkPhase = "make -C ../Tests";
> +  checkInputs = [ pkgs.glibcLocales  ];

why do you want to remove the checkPhase ?
