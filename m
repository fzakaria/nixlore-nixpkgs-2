From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbixWeb could not connect to a database
Date: Tue, 02 Nov 2021 13:13:37 +0000
Message-ID: <144104.c957543229@nixpkgs.nixlore.dev>
In-Reply-To: <144104@nixpkgs.nixlore.dev>
References: <144104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144104#issuecomment-957543229
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your password ends up in the nix store and is readable by any user on the OS. Then you commit your configuration to github and the situation worsens. Unfortunately we must avoid `password` options in NixOS.

It's up to end user to decide. I'd use blocks like this for example:

```
zbxMysqlPassFile = "/etc/nixos/creds/mysql-zabbix";
zbxMysqlPass = (builtins.readFile zbxMysqlPassFile);
```

Otherwise you'll end up with over engineered costructions with nix functions generating php functions, etc. It's pretty annoying to debug.
