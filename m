From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Change clickhouse's module conf directory to permit overrides
Date: Sun, 14 Aug 2022 14:07:10 +0000
Message-ID: <186660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186660
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module already creates the file `/etc/clickhouse-server/config.xml`.

If the service uses this file for config instead of the one in the package, it permits to override the conf like this:
```nix
environment.etc."clickhouse-server/config.d/logging.xml".text = ''
  <clickhouse>
    <logger>
      <level>notice</level>
    <logger>
  </clickhouse>
'';
```
###### Description of changes

`systemd.services.clickhouse.serviceConfig.ExecStart` now uses `/etc/clickhouse/` config.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186660
base-commit: 6512b21eabb4d52e87ea2edcf31a288e67b2e4f8
