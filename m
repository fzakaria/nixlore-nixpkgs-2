From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Sun, 21 May 2023 20:18:57 +0000
Message-ID: <197607.c1556281769@nixpkgs.nixlore.dev>
In-Reply-To: <197607@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#issuecomment-1556281769
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything I can do to help get this done?

I have a rust project at work that uses odbc-api to connect to mssql. I recently updated the `flake.nix` for that project which follows unstable nixpkgs, and I'm getting this message:

>OpenSSL 1.1 is reaching its end of life on 2023/09/11 and cannot be supported through the NixOS 23.05 release cycle. https://www.openssl.org/blog/blog/2023/03/28/1.1.1-EOL/

Note that ODBC Driver 17 for SQL Server depends on OpenSSL 1.0 or 1.1:

>[Microsoft][ODBC Driver 17 for SQL Server]SSL Provider: [OpenSSL library could not be loaded, make sure OpenSSL 1.0 or 1.1 is installed]

The temp work around is simple enough:

```
nixpkgs.config.permittedInsecurePackages = [
  "openssl-1.1.1t"
];
```

I'm guessing msodbcsql18 is the way forward.
