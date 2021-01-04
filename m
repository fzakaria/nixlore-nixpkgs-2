From: "criena" <criena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Miniflux: PostgreSQL server is forced to be local
Date: Mon, 04 Jan 2021 11:23:12 +0000
Message-ID: <108386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108386
X-GitHub-Login: criena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When trying to define a DB server, I get the following error:
```
# nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
error: The option `services.miniflux.config.DATABASE_URL' has conflicting definitions, in `/etc/nixos/configuration.nix' and `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/web-apps/miniflux.nix'.
(use '--show-trace' to show detailed location information)
```
Also it appears that the package sets `services.postgresql.enable = true;` without checking whether a DB server was already specified or not. And the created systemd service requires `postgresql.service` to run.

**To Reproduce**

Nix config:
```
services.miniflux = {
  config = {
    DATABASE_URL = "postgresql://username:password@host/database";
    LISTEN_ADDR = "localhost:8080";
  };
  enable = true;
};
```
**Expected behavior**

The package should not take care of the PostgreSQL part itself.

**Notify maintainers**

@nornagon
@JohnAZoidberg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108386
