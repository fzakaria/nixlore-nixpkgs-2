From: "shoetten" <shoetten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading timescaledb plugin causes issues with ensureDatabases/ensureUsers
Date: Sat, 13 Sep 2025 20:54:34 +0000
Message-ID: <214367.c3288842886@nixpkgs.nixlore.dev>
In-Reply-To: <214367@nixpkgs.nixlore.dev>
References: <214367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214367#issuecomment-3288842886
X-GitHub-Login: shoetten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately still very much not stale, with this config

```nix
services.postgresql = {
  enable = true;
  package = pkgs.postgresql_17;
  extensions = ps: with ps; [ postgis timescaledb ];
  settings.shared_preload_libraries = [ "timescaledb" ];
  ensureDatabases = [ "..." ];
  ...
};
```

Results in this error after upgrade
```
Sep 13 22:45:11 vm-postgres systemd[1]: Started PostgreSQL Server.
Sep 13 22:45:11 vm-postgres postgres[378]: [378] ERROR:  could not access file "$libdir/timescaledb-2.21.3": No such file or directory
```

and clients fail to connect. The workaround with `ALTER EXTENSION timescaledb UPDATE;` still works, though.
