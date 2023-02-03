From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading timescaledb plugin causes issues with ensureDatabases/ensureUsers
Date: Fri, 03 Feb 2023 13:20:59 +0000
Message-ID: <214367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214367
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If you have `ensureDatabases` in your `postgresql` nixos config and you're using timescaledb _and_ timescale has been updated then postgresql will fail to start because it won't be able to ensureDatabases, since it can't find the plugin. This can be fixed with `sudo -u postgres psql postgres -c 'ALTER EXTENSION timescaledb UPDATE;'`, but you need to first remove ensureDatabases from your config because you can't start postgresql otherwise...

### Steps To Reproduce

```nix
{
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_14;
    extraPlugins = [ pkgs.postgresql14Packages.timescaledb ];
    settings.shared_preload_libraries = "timescaledb";
    ensureDatabases = [ "exampledb" ];
  };
}
```

And then deploy again after updating nixpkgs after timescaledb was updated. This gives this error:

```
LOG:  background worker "TimescaleDB Background Worker Scheduler" (PID 217019) exited...
ERROR:  could not access file "$libdir/timescaledb-2.9.1": No such file or directory
```

This causes the `ExecStartPost` of the postgresql service to fail.

### Expected behavior

It upgrades cleanly, or at least doesn't cause postgresql.service to fail to start

### Notify maintainers

@marsam

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214367
