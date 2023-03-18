From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5/modules/qtbase.nix: omit --host and --build configureFlags
Date: Sat, 18 Mar 2023 15:41:56 +0000
Message-ID: <220315.rc1141038436@nixpkgs.nixlore.dev>
In-Reply-To: <220315.patch.9480cc2cd39d@nixpkgs.nixlore.dev>
References: <220315@nixpkgs.nixlore.dev> <220315.patch.9480cc2cd39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220315#discussion_r1141038436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -200,6 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
>    PSQL_LIBS = lib.optionalString (postgresql != null) "-L${postgresql.lib}/lib -lpq";
>  
>    # TODO Remove obsolete and useless flags once the build will be totally mastered
> +  configurePlatforms = [ ];

```suggestion
  # do not pass --host and --build to configureFlags as QT's configure script doesn't understand them
  configurePlatforms = [ ];
  # TODO Remove obsolete and useless flags once the build will be totally mastered
```
