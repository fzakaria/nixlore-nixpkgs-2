From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: msodbc17: TCP Provider: Error code 0x10
Date: Wed, 07 Jun 2023 12:16:35 +0000
Message-ID: <235407.c1580689792@nixpkgs.nixlore.dev>
In-Reply-To: <235407@nixpkgs.nixlore.dev>
References: <235407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235407#issuecomment-1580689792
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I figured it out with a bit of luck. 3 issues in my script:

 - `docker run -p ` had the port order mixed up
 - `odbc.ini`
   * MSSQL doesn't support `Servername`, but uses `Server` instead - wireshark showed this as `iusql` was making DNS queries
   * MSSQL doesn't support `Port`, it needs `Server = XXX,<portnumberhere>`
 - `openssl_1_` had to be added to the `LD_LIBRARY_PATH`

It surprised me that `openssl` was used in the rpath, but `openssl_1_1` has to be used in the library path :shrug: . I don't know if this requires a PR, but it's working for me at the moment.

This is the resulting, functioning script:
```nix
{
  pkgs ? (import <nixpkgs> {
    config.allowUnfree = true;
    config.permittedInsecurePackages = [
      "openssl-1.1.1u"
    ];
  })
}:
let
    Driver="ODBC Driver 17 for SQL Server";
    Database="tempdb";
    Server="localhost";
    UserName="SA";
    Password="1Secure*Password1";
    Port="1433";
    mssql17 = import ./mssql.nix { inherit pkgs; };
in
pkgs.mkShell {
  packages = with pkgs; [
    shadow
    podman
    python39
    unixODBC
    unixODBCDrivers.msodbcsql17
  ];

  shellHook = ''
    # Setup ODBC for mysql17
    # https://stackoverflow.com/a/51266453
    export ODBCSYSINI=$(pwd)/.odbc
    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath (with pkgs; [openssl_1_1 stdenv.cc.cc.lib unixODBC])}
    mkdir -p .odbc

    # driver config
    echo "
[ODBC Driver 17 for SQL Server]
Description=Microsoft ODBC Driver 17 for SQL Server
Driver=$(ls -1 ${pkgs.unixODBCDrivers.msodbcsql17}/lib/*.so*)
" > .odbc/odbcinst.ini

    # odbc DSN config
    echo "
[ms]
Description=MSSQL test
Driver=ODBC Driver 17 for SQL Server
Database=tempdb
Server=${Server},${Port}
" > .odbc/odbc.ini

    # Script to start mssql server 2017
    echo "
#!/usr/bin/env bash
set -eux

docker run --rm \
    --name mssql2017_test \
    -e SA_PASSWORD='${Password}' \
    -e SQLSERVER_USER='${UserName}' \
    -e SQLSERVER_DBNAME='${Database}' \
    -e SQLSERVER_DRIVER='${Driver}' \
    -e ACCEPT_EULA=Y \
    -e MSSQL_PID='Developer' \
    -p ${Port}:1433 \
    mcr.microsoft.com/mssql/server:2017-latest
" > start_container.sh
    chmod +x start_container.sh
  '';
}
```
