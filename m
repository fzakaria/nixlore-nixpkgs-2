From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mysql_cant_create_custom_datadir_except_default_value_?= =?utf-8?q?=EF=BC=9F?=
Date: Sat, 18 Dec 2021 00:58:55 +0000
Message-ID: <151093.c997112824@nixpkgs.nixlore.dev>
In-Reply-To: <151093@nixpkgs.nixlore.dev>
References: <151093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151093#issuecomment-997112824
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you run the following command in a terminal as `root` and then start the service?
```sh
mkdir -p /ah/prehonor/Programmers/mysql/data_2
```

Can you provide some additional context about your custom `dataDir` please? Is it on a mounted drive? Special file system? What permissions does the existing folder structure have?

I also noticed that you didn't set `services.mysql.user`, which is a problem if you set `user = root` in your `services.mysql.configFile` because `systemd` will run the service as an unprivileged user `mysql`, but the database will try to escalate privileges to `root`.
