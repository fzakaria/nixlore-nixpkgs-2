From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Add Pterodactyl Panel and Daemon
Date: Sun, 07 Jun 2020 17:22:41 +0000
Message-ID: <89753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89753
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

Adds the Pterodactyl game server management panel and back-end daemon as packages, and adds service modules to use them inside NixOS.

The panel written using PHP's Laravel framework, and the daemon in NodeJS. My package derivations were created using `composer2nix` and `node2nix` respectively.

- [Pterodactyl website](https://pterodactyl.io/)
- [Panel repository](https://github.com/pterodactyl/panel)
- [Panel setup guide](https://pterodactyl.io/panel/0.7/getting_started.html)
- [Daemon repository](https://github.com/pterodactyl/daemon)
- [Daemon setup guide](https://pterodactyl.io/daemon/0.6/installing.html)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The below config should be enough to set up both the panel and daemon with dependencies:

nixos config
```nix
{ config, pkgs, ... }:

{
  networking.firewall.allowedTCPPorts = [ 80 ];
  networking.hosts."127.0.0.1" = [ "pterodactyl.lan" ];

  services = {
    mysql = {
      enable = true;
      package = pkgs.mariadb;
      ensureDatabases = [ "panel" ];
      ensureUsers = [{
        name = "pterodactyl";
        ensurePermissions = { "panel.*" = "ALL PRIVILEGES"; };
      }];
    };

    redis = {
      enable = true;
      requirePass = "1234";
    };

    pterodactyl-panel = {
      enable = true;
      app = { serviceAuthor = "mail@example.com"; };

      database = {
        username = "pterodactyl";
        password = "pterodactyl";
      };

      redis.password = "1234";

      ensureUsers = [{
        firstName = "Joe";
        lastName = "Bloggs";
        username = "admin;
        email = "mail@example.com";
        password = "1234";
      }];
    };

    pterodactyl-daemon = {
      enable = true;
      configFile = ./daemon-config.json;
    };
  };
}
```
daemon-config.json
```json
{
    "web": {
        "host": "0.0.0.0",
        "listen": 8080,
        "ssl": {
            "enabled": false,
            "certificate": "/etc/letsencrypt/live/pterodactyl.lan/fullchain.pem",
            "key": "/etc/letsencrypt/live/pterodactyl.lan/privkey.pem"
        }
    },
    "docker": {
        "container": {
            "user": null
        },
        "network": {
            "name": "pterodactyl_nw"
        },
        "socket": "/var/run/docker.sock",
        "autoupdate_images": true
    },
    "filesystem": {
        "server_logs": "/tmp/pterodactyl"
    },
    "internals": {
        "disk_use_seconds": 30,
        "set_permissions_on_boot": true,
        "throttle": {
            "enabled": true,
            "kill_at_count": 5,
            "decay": 10,
            "lines": 1000,
            "check_interval_ms": 100
        }
    },
    "sftp": {
        "path": "/var/lib/pterodactyl/daemon-data",
        "ip": "0.0.0.0",
        "port": 2022,
        "keypair": {
            "bits": 2048,
            "e": 65537
        }
    },
    "logger": {
        "path": "logs/",
        "src": false,
        "level": "info",
        "period": "1d",
        "count": 3
    },
    "remote": {
        "base": "http://192.168.0.42"
    },
    "uploads": {
        "size_limit": 100
    },
    "keys": [
        "FILL_ME_IN"
    ]
}
```
Although the database and user is created, it is necessary to manually assign a password to the database user:
```bash
$ mysql
> ALTER USER 'pterodactyl'@'localhost' IDENTIFIED BY '1234' 
```
Currently there is a problem with the `panel-setup` service script causing it to fail when generating the app key. This needs to be fixed as a priority, but can be worked around by running `DATA_DIR=/var/lib/pterodactyl/panel php artisan key:generate --force` from `/var/lib/pterodactyl/panel` and then `sudo systemctl restart pterodactyl-panel-setup`.

There are also a few `TODO`s dotted throughout where things can definitely be improved or need fixing. I would appreciate help with this if anybody could lend a hand; my Bash skills are almost as woeful as my Nix skills.

Some manual configuration is still required to fully test the service. Once the panel is up and running, you can access it in your browser on `pterodactyl.lan`. Log in with `admin` and `1234`, go to the admin panel and create a new location, then a node assigned to the location. Creating a node will give you a config file which should be placed in `daemon-config.json` (it will give you a secret key that my example does not include).

Once up and running, I have not yet encountered any bugs. I have successfully managed to create a Minecraft server through the panel and connect to it.

A lot of the daemon tries to write to the read-only store so I have included a patch to use an environment variable to specify the location instead. There are possibly areas of code where this still needs patching.

I have not tested the mail drivers; there is no obvious reason why these should fail, but should be tested before merging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89753
base-commit: 148bf83ceeaabf862cb83cf1e988bc8761a054a4
