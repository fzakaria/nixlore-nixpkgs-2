From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Wed, 27 Sep 2023 15:08:34 +0000
Message-ID: <197607.rc1338765060@nixpkgs.nixlore.dev>
In-Reply-To: <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1338765060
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

What is this needed for?
