From: "jrseliga" <jrseliga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Thu, 05 Oct 2023 20:44:55 +0000
Message-ID: <197607.c1749615690@nixpkgs.nixlore.dev>
In-Reply-To: <197607@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#issuecomment-1749615690
X-GitHub-Login: jrseliga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SamirTalwar hope I'm not too unfairly hijacking this PR.

I've installed `unixODBCDrivers.msodbcsql18` and `php80Extensions.pdo_sqlsrv`. However, when attempting to make a connection to the SQL Server I receive:

```
This extension requires the Microsoft ODBC Driver for SQL Server to communicate with SQL Server.
Access the following URL to download the ODBC Driver for SQL Server for x64: https://go.microsoft.com/fwlink/?LinkId=163712
```

Is it possible `msodbcsql18` is not being properly registered in `obdcinst.ini` after install?

I'm extremely new to the Nix world, but it looks like there is a [mechanism](https://github.com/NixOS/nixpkgs/blob/75565166d67449ecfbb132d81da9e3a4bef29dc3/nixos/modules/config/unix-odbc-drivers.nix#L24C1-L27) intended for `unixODBCDrivers` to be registered in `odbcinst.ini`?
