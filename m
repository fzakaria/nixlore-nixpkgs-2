From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Wed, 27 Sep 2023 15:08:18 +0000
Message-ID: <197607.rc1338764695@nixpkgs.nixlore.dev>
In-Reply-To: <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1338764695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -181,6 +181,104 @@
> [...]
> +            "lib/libmsodbcsql-${versionMajor}.${versionMinor}.so.${versionAdditional}";
> +      };
> +
> +      meta = with lib; {
> +        description = "ODBC Driver ${versionMajor} for SQL Server";
> +        homepage = "https://learn.microsoft.com/en-us/sql/connect/odbc/linux-mac/installing-the-microsoft-odbc-driver-for-sql-server?view=sql-server-ver16";
> +        sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +        platforms = platforms.darwin ++ platforms.linux;

```suggestion
        platforms = platforms.unix
```
