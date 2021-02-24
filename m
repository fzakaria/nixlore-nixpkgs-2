From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: properly configure mariadb for galera recovery
Date: Wed, 24 Feb 2021 13:40:24 +0000
Message-ID: <113487.c785082591@nixpkgs.nixlore.dev>
In-Reply-To: <113487@nixpkgs.nixlore.dev>
References: <113487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113487#issuecomment-785082591
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin no, the script isn't meant to be called directly but instead referenced from a `systemd` service (or alternative):

```
VAR=$(cd ${cfg.package}/bin/..; ${cfg.package}/bin/galera_recovery);
```

The `cd` call first is what upstream (and other distros) ship.
