From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nextcloud: nextcloud-setup-start doesn't quote contents of admin passfile
Date: Sat, 20 Aug 2022 23:18:00 +0000
Message-ID: <187655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187655
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If the admin password stored in `config.services.nextcloud.config.adminpassFile` contains spaces, the generated `/nextcloud-setup-start` script won't escape them when passing them to `nextcloud-occ maintenance:install --admin-pass`:

```
$ sudo -u nextcloud bash -ex /nix/store/b6aaas1lmb8qvxr0inyc5n3pphjdrqnh-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start
+ set -e
+ '[' '!' -r /run/agenix/nextcloud-admin-password ']'
+ '[' -z 'example password with spaces' ']'
+ ln -sf /nix/store/ksa8k3bm1zddp4m7kx4f5jxdhhfqkqjf-nextcloud-24.0.4/apps /var/lib/nextcloud/
+ ln -sfT /nix/store/59pmybp4zmzg9scw92039xcpx4bg8mwm-nix-apps /var/lib/nextcloud/nix-apps
+ for dir in /tank/shared/nextcloud/config /tank/shared/nextcloud/data /var/lib/nextcloud/store-apps /var/lib/nextcloud/nix-apps
+ '[' '!' -e /tank/shared/nextcloud/config ']'
+ install -o nextcloud -g nextcloud -d /tank/shared/nextcloud/config
+ for dir in /tank/shared/nextcloud/config /tank/shared/nextcloud/data /var/lib/nextcloud/store-apps /var/lib/nextcloud/nix-apps
+ '[' '!' -e /tank/shared/nextcloud/data ']'
+ install -o nextcloud -g nextcloud -d /tank/shared/nextcloud/data
+ for dir in /tank/shared/nextcloud/config /tank/shared/nextcloud/data /var/lib/nextcloud/store-apps /var/lib/nextcloud/nix-apps
+ '[' '!' -e /var/lib/nextcloud/store-apps ']'
++ stat -c %G /var/lib/nextcloud/store-apps
+ '[' nextcloud '!=' nextcloud ']'
+ for dir in /tank/shared/nextcloud/config /tank/shared/nextcloud/data /var/lib/nextcloud/store-apps /var/lib/nextcloud/nix-apps
+ '[' '!' -e /var/lib/nextcloud/nix-apps ']'
++ stat -c %G /var/lib/nextcloud/nix-apps
+ '[' nextcloud '!=' nextcloud ']'
+ ln -sf /nix/store/sqf159n6fya2z7xdzkskwi2gxn762h5i-nextcloud-config.php /tank/shared/nextcloud/config/override.config.php
+ [[ ! -e /tank/shared/nextcloud/config/config.php ]]
+ export DBPASS=
+ DBPASS=
+ export 'ADMINPASS=example password with spaces'
+ ADMINPASS='example password with spaces'
+ /nix/store/fa1g08w05fknjlgknf1hi94wqkm6ifwg-nextcloud-occ/bin/nextcloud-occ maintenance:install --admin-pass example password with spaces --admin-user admin --data-dir /tank/shared/nextcloud/data --database pgsql --database-host /run/postgresql --database-name nextcloud --database-pass --database-user nextcloud


  Too many arguments, expected arguments "command".


maintenance:install [--database DATABASE] [--database-name DATABASE-NAME] [--database-host DATABASE-HOST] [--database-port DATABASE-PORT] [--database-user DATABASE-USER] [--database-pass [DATABASE-PASS]] [--database-table-space [DATABASE-TABLE-SPACE]] [--admin-user ADMIN-USER] [--admin-pass ADMIN-PASS] [--admin-email [ADMIN-EMAIL]] [--data-dir DATA-DIR]
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `config.services.nextcloud.config.adminpassFile` to a file containing spaces.
2. Delete existing Nextcloud configuration (e.g., `/var/lib/nextcloud/config`) and rebuild with `nixos-rebuild`.
4. Observe that the rebuild fails due to `nextcloud-occ maintenance:install`.

### Expected behavior
The rebuild succeeded.

### Notify maintainers
@schneefux 
@bachp 
@globin 
@Ma27 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.61, NixOS, 22.11 (Raccoon), 22.11.20220819.495b19d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(alex): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187655
