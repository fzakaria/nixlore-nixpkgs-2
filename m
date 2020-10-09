From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.2.1
Date: Fri, 09 Oct 2020 04:37:29 +0000
Message-ID: <99964.rc502184837@nixpkgs.nixlore.dev>
In-Reply-To: <99964.patch.6a4c1972a222@nixpkgs.nixlore.dev>
References: <99964@nixpkgs.nixlore.dev> <99964.patch.6a4c1972a222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99964#discussion_r502184837
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${opencascade}/include/oce";
> +
> +  installPhase = ''
> +    make install INSTALL=${coreutils}/bin/install DESTDIR=$out PREFIX=
> +  '';

```suggestion
  installFlags = [
    "INSTALL=${coreutils}/bin/install"
    "DESTDIR=$(out)"
    "PREFIX="
  ];
```

If you replace the `installPhase`, anyone overriding this package cannot use `preInstall` and `postInstall`. See the full implementation of `installPhase`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1077
