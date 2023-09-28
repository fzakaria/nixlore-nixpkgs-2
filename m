From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Thu, 28 Sep 2023 13:06:55 +0000
Message-ID: <197607.rc1340124979@nixpkgs.nixlore.dev>
In-Reply-To: <197607.rc1338765060@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.rc1338765060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1340124979
X-GitHub-Login: SamirTalwar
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

It's the same explanation for all ODBC drivers, so I added a long comment to the top of the file and short comments near each `passthru`.
