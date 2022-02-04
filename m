From: "maxwindiff" <maxwindiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix invalid PLUGIN_AUTH_PAM value
Date: Fri, 04 Feb 2022 05:25:02 +0000
Message-ID: <145159.c1029644460@nixpkgs.nixlore.dev>
In-Reply-To: <145159@nixpkgs.nixlore.dev>
References: <145159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145159#issuecomment-1029644460
X-GitHub-Login: maxwindiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've brought the PR up to date and made some small changes. Seems to be working:

```
 21:19:34 nixpkgs (fix-mariadb-auth-pam-flag) % nix shell mariadb.server -f $PWD 
Restored session: Thu Feb  3 21:19:34 PST 2022
 21:19:37 nixpkgs (fix-mariadb-auth-pam-flag) % mariadbd --help
mariadbd  Ver 10.6.5-MariaDB for osx10.17 on arm64 (MariaDB Server)
Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Starts the MariaDB database server.

Usage: mariadbd [OPTIONS]

For more help options (several pages), use mysqld --verbose --help.
```

@aanderse - I think the other `OFF`s are valid. The `-DPLUGIN_*` variables seem to follow a different convention.
