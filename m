From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: module cleanup
Date: Mon, 20 Dec 2021 20:08:44 +0000
Message-ID: <151255.c998234215@nixpkgs.nixlore.dev>
In-Reply-To: <151255@nixpkgs.nixlore.dev>
References: <151255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151255#issuecomment-998234215
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse you have removed the automatic creation of the `cfg.dataDir` folder.
With this configuration:
```
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
    dataDir = "/var/data/db/mysql";
  };
```
Error:
```
дек 20 22:58:13 tech systemd[1]: Starting MySQL Server...
дек 20 22:58:13 tech systemd[68572]: mysql.service: Failed to set up mount namespacing: /run/systemd/unit-root/var/data/db/mysql: No such file or directory
дек 20 22:58:13 tech systemd[68572]: mysql.service: Failed at step NAMESPACE spawning /nix/store/7k1m7a01p1c1v88ql771rssjis3g30xf-unit-script-mysql-pre-start/bin/mysql-pre-start: No such file or directory
дек 20 22:58:13 tech systemd[1]: mysql.service: Control process exited, code=exited, status=226/NAMESPACE
дек 20 22:58:13 tech systemd[1]: mysql.service: Failed with result 'exit-code'.
дек 20 22:58:13 tech systemd[1]: Failed to start MySQL Server.

```
