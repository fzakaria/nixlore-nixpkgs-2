From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: msodbc17: TCP Provider: Error code 0x10
Date: Thu, 01 Jun 2023 15:29:49 +0000
Message-ID: <235407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235407
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When on linux and trying to connect to a MSSQL 17 database with msodbc17 driver, the connection cannot be established. The port is open and installing they system's drivers works like a charm, but the nix packages don't.

### Steps To Reproduce

1. Use the script below and enter `nix-shell`
```nix
{
  pkgs ? (import <nixpkgs> {
    config.allowUnfree = true;
  })
}:
let
    Driver="ODBC Driver 17 for SQL Server";
    Database="tempdb";
    Servername="localhost";
    UserName="SA";
    Password="1Secure*Password1";
    Port="49198";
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
Servername=localhost
UserName=SA
Password=1Secure*Password1
Port=49198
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
    -p 1433:${Port} \
    mcr.microsoft.com/mssql/server:2017-latest
" > start_container.sh
    chmod +x start_container.sh
  '';
}
```
2. Start the ms sql container with `./start_container.sh` (if it doesn't work due to podman, try docker)
3. open another shell and try to connect to the db once the container has started using `iusql -v ms`

### Expected behavior

`iusql` should be able to connect the started mssql container.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

This arose while trying to use pydobc and this is the smallest version of the problem I could distill it to.

`export ODBCSYSINI=$(pwd)/.odbc` is necessary as there is no ODBC driver configuration in the nix package and it had to be generated using the template from the [DEB](https://packages.microsoft.com/debian/11/prod/pool/main/m/msodbcsql17/msodbcsql17_17.9.1.1-1_amd64.deb)

### Notify maintainers

@spencerjanssen

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-72-generic, Linux Mint, 21.1 (Vera), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235407
