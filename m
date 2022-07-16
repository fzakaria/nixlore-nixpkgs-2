From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: init at 7.1.1-23; nixos/onlyoffice: init
Date: Sat, 16 Jul 2022 10:13:58 +0000
Message-ID: <181258.c1186142502@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258#issuecomment-1186142502
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to run this on my server and it looks already promising.
```
services.onlyoffice = {
  enable = true;
  port = 8000;
};
```
Is it possible to give the `port` option an default value for services like `spellchecker` and `documentserver` as specified in this table https://helpcenter.onlyoffice.com/installation/docs-community-open-ports.aspx
Just having `services.onlyoffice.enable = true;` and thats it would be fun :D  

When trying to use the module like above I get an error for Nginx because the port 80 is already used by Caddy on my server. Is Nginx required if I just want to have `documentserver` and `spellchecker` module? If Nginx is only required for the example server, I would make it optional and disabled by default.

`onlyoffice-docservice` is failing because it is unable to establish a `postgresql`  connection
```
sql: error: connection to server on socket "/run/postgresql/.s.PGSQL.5432" failed: No such file or directory
```
Could the postgresql backend created automatically on localhost unless specified otherwise?
