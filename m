From: "xabufr" <xabufr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/automysqlbackup: update references to renamed option
Date: Thu, 28 Dec 2023 13:03:09 +0000
Message-ID: <234687.c1871158946@nixpkgs.nixlore.dev>
In-Reply-To: <234687@nixpkgs.nixlore.dev>
References: <234687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234687#issuecomment-1871158946
X-GitHub-Login: xabufr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, I fixed it by setting:

```
services.automysqlbackup.settings.mysql_dump_port = "";
```

Otherwise the script uses the default port `3306` from https://github.com/sixhop/AutoMySQLBackup/blob/master/automysqlbackup#L78 and I think it doesn't uses mariadb socket and tries to connect through TCP (and not the unix socket with socket auth).
