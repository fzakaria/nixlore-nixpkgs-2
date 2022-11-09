From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] MariaDB: 10.9.4, 10.8.6, 10.6.11, 10.5.18 and 10.4.27
Date: Wed, 09 Nov 2022 23:01:22 +0000
Message-ID: <200197.c1309506082@nixpkgs.nixlore.dev>
In-Reply-To: <200197@nixpkgs.nixlore.dev>
References: <200197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200197#issuecomment-1309506082
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting failures in the final link of ~`mariadb_109`~ `mariadb-embedded` on aarch64-linux too:

```
/nix/store/6ahp7jcb5x8b76j6jfkhzm6wwnd8za8c-binutils-2.39/bin/ld: libmariadbd.a(ha_innodb.cc.o): in function `innodb_monitor_set_option(monitor_info_t const*, mon_option_t) [clone .isra.0]':
ha_innodb.cc:(.text+0x2808): undefined reference to `__aarch64_ldset8_relax'
/nix/store/6ahp7jcb5x8b76j6jfkhzm6wwnd8za8c-binutils-2.39/bin/ld: ha_innodb.cc:(.text+0x28ac): undefined reference to `__aarch64_ldclr8_relax'
...
```

...continuing similarly for 22 pages...

Edit: I see this is an existing failure. Disregard.
