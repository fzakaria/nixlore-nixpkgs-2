From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Wed, 27 Sep 2023 15:07:42 +0000
Message-ID: <197607.rc1338763936@nixpkgs.nixlore.dev>
In-Reply-To: <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1338763936
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -181,6 +181,104 @@
> [...]
> +      passthru = {
> +        fancyName = "ODBC Driver ${versionMajor} for SQL Server";
> +        driver =
> +          if stdenv.targetPlatform.isDarwin
> +          then
> +            "lib/libmsodbcsql.${versionMajor}.dylib"
> +          else
> +            "lib/libmsodbcsql-${versionMajor}.${versionMinor}.so.${versionAdditional}";

This can be squashed into:

```suggestion
        driver = "lib/libmsodbcsql.${versionMajor}.${if stdenv.isDarwin the "dylib" else "${versionMinor}.so.${versionAdditional}"}"
```

That `versionAdditional` in the end needs to be validated on a Linux machine...
