From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Thu, 28 Sep 2023 09:01:17 +0000
Message-ID: <197607.rc1339779559@nixpkgs.nixlore.dev>
In-Reply-To: <197607.rc1338765060@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.rc1338765060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1339779559
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -181,6 +181,104 @@
> [...]
> +
> +      postFixup = lib.strings.optionalString stdenv.targetPlatform.isLinux ''
> +        patchelf --set-rpath ${lib.makeLibraryPath [ unixODBC openssl libkrb5 libuuid stdenv.cc.cc ]} \
> +          $out/lib/libmsodbcsql-${versionMajor}.${versionMinor}.so.${versionAdditional}
> +      '';
> +
> +      passthru = {
> +        fancyName = "ODBC Driver ${versionMajor} for SQL Server";

> It's useful when building upon it to generate the `odbcinst.ini` file. [Here's an example.](https://github.com/hasura/graphql-engine/blob/47baf4addc33f5f88ecc2309691418a6753a2b11/nix/shell.nix#L20-L32)

It'd be nice to comment something near this, near the `passthru` value...
