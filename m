From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable start gitea: Your database is for newer gitea
Date: Thu, 11 Aug 2022 10:27:51 +0000
Message-ID: <186078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186078
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I setup gitea at my server for a long time ago, today I update flake dependencies and switch, when running activate script, gitea.service cannot restart successful

`journalctl -xeu gitea.service` output:
```
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 cmd/migrate.go:34:runMigrate() [I] AppPath: /nix/store/i3b6zppgjs7is6rsx40shcm5gxwrcld0-gitea-1.16.9/bin/gitea
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 cmd/migrate.go:35:runMigrate() [I] AppWorkPath: /var/lib/gitea
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 cmd/migrate.go:36:runMigrate() [I] Custom path: /var/lib/gitea/custom
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 cmd/migrate.go:37:runMigrate() [I] Log path: /var/lib/gitea/log
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 cmd/migrate.go:38:runMigrate() [I] Configuration file: /var/lib/gitea/custom/conf/app.ini
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 ...om/urfave/cli/app.go:277:Run() [I] PING DATABASE postgres
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 ...ations/migrations.go:428:Migrate() [I] [SQL] SELECT tablename FROM pg_tables WHERE schemaname = $1 AND tablename = $2 [public version] - 1.355509ms
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 cmd/migrate.go:40:runMigrate() [I] [SQL] SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS WHERE table_schema = $1 AND table_name = $2 AND column_name = $3 [public version id] - 8.207471ms
Aug 11 10:10:25 Server gitea-pre-start[3549]: Your database (migration version: 224) is for a newer Gitea, you can not use the newer database for this old Gitea release (211).
Aug 11 10:10:25 Server gitea-pre-start[3549]: Gitea will exit to keep your database safe and unchanged. Please use the correct Gitea release, do not change the migration version manually (incorrect manual operation may lose data).
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 cmd/migrate.go:40:runMigrate() [I] [SQL] SELECT column_name FROM INFORMATION_SCHEMA.COLUMNS WHERE table_schema = $1 AND table_name = $2 AND column_name = $3 [public version version] - 5.015662ms
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 ...rm.io/xorm/engine.go:1139:Get() [I] [SQL] SELECT "id", "version" FROM "version" WHERE "id"=$1 LIMIT 1 [1] - 377.877µs
Aug 11 10:10:25 Server gitea-pre-start[3549]: 2022/08/11 10:10:25 ...ations/migrations.go:462:Migrate() [F] Your database (migration version: 224) is for a newer Gitea, you can not use the newer database for this old Gitea release (211).
Aug 11 10:10:25 Server gitea-pre-start[3549]:         Gitea will exit to keep your database safe and unchanged. Please use the correct Gitea release, do not change the migration version manually (incorrect manual operation may lose data).
Aug 11 10:10:25 Server systemd[1]: gitea.service: Control process exited, code=exited, status=1/FAILURE
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix flake update`
2. `sudo nixos-rebuild switch --flake .#HOSTNAME`

### Expected behavior
Services be able to restarted.

### Additional context
Gitea configuration
``` nix
  services = {
    gitea = {
      enable = true;
      database = {
        type = "postgres";
        passwordFile = config.sops.secrets.dbpass.path;
      };
      domain = "DOMAIN";
      rootUrl = "DOMAIN";
      httpPort = 3001;
    };

    nginx.virtualHosts."DOMAIN" = {
      enableACME = true;
      forceSSL = true;
      locations."/".proxyPass = "http://localhost:3001/";
    };

    postgresql = {
      authentication = ''
        local gitea all ident map=gitea-users
      '';
      identMap = ''
        gitea-users gitea gitea
      '';
    };
  };
```
### Notify maintainers

@srhb @Ma27 @disassembler @kolaente @techknowlogick

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
``` console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.20220810.e4c9d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186078
