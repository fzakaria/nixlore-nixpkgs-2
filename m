From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Fri, 06 Oct 2023 01:30:33 +0000
Message-ID: <197607.c1749867260@nixpkgs.nixlore.dev>
In-Reply-To: <197607@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#issuecomment-1749867260
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jrseliga I used to do this in a `flake.nix` to get around the issue. The versions below will have to be updated. I'm not sure if this should be done automatically or not. Someone else will have to comment towards that.

```nix
shellHook = ''
  # see https://www.systutorials.com/docs/linux/man/7-unixODBC/
  # Overloads path to unixODBC configuration files. By default equals to '/etc'.
  export ODBCSYSINI=$(realpath ./)

  echo "[ODBC Driver 17 for SQL Server]" > ./odbcinst.ini
  echo "Description = ODBC Driver 17 for SQL Server" >> ./odbcinst.ini
  echo "Driver = ${pkgs.unixODBCDrivers.msodbcsql17}/lib/libmsodbcsql-17.7.so.1.1" >> ./odbcinst.ini
'';
```
