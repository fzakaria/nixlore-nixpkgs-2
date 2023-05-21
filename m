From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: 3.8.5.50499 -> 3.8.6.50504
Date: Sun, 21 May 2023 14:20:18 +0000
Message-ID: <233044.c1556191906@nixpkgs.nixlore.dev>
In-Reply-To: <233044@nixpkgs.nixlore.dev>
References: <233044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233044#issuecomment-1556191906
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this! Can you please also add the contents of /share/icons?
> /share/man would be good to in order to have man pages for the cli commands.

Actually I might just expose all `/share` from insync vendor package:

```
$ tree -L 2  ./result/share
./result/share
├── applications
│   ├── insync.desktop
│   └── insync-helper.desktop
├── doc
│   └── insync
├── icons
│   └── hicolor
├── man
│   └── man1
└── mime
    └── packages
```

Btw, what are you looking from having /share/icons exposed in the top-level package? I am still getting nonetheless:

```
$ ./result/bin/insync start --no-daemon
QSystemTrayIcon::setVisible: No Icon set
```
