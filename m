From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediawiki doesn't work with postgres
Date: Wed, 27 Jul 2022 12:55:13 +0000
Message-ID: <183097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183097
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
config:
```nix
    name = "Test Wiki";
    passwordFile = ".../admin_password";
    database = {
      type = "postgres";
      socket = "/var/run/postgresql/.s.PGSQL.5432";
      host = "127.0.0.1";
      port = 5432;
      name = "mediawiki";
      user = "mediawiki";
      passwordFile = ".../db_password";
    };
```
the install script generated:
```bash
/nix/store/...-php-with-extensions-8.1.7/bin/php /nix/store/...mediawiki-full-1.37.2/share/mediawiki/maintenance/install.php \
  --confpath /tmp \
  --scriptpath / \
  --dbserver 127.0.0.1:/var/run/postgresql/.s.PGSQL.5432 \
  --dbport 5432 \
  --dbname mediawiki \
  --dbuser mediawiki \
  --dbpassfile .../db_password \
  --passfile .../admin_password \
  Test Wiki \
  admin 
```
Fixed install script:
```bash
/nix/store/...-php-with-extensions-8.1.7/bin/php /nix/store/...mediawiki-full-1.37.2/share/mediawiki/maintenance/install.php \
  --confpath /tmp \
  --scriptpath / \
  --dbtype postgres \
  --dbserver 127.0.0.1 \
  --dbport 5432 \
  --dbname mediawiki \
  --dbuser mediawiki \
  --dbpassfile .../db_password \
  --passfile .../admin_password \
  "Test Wiki" \
  admin 
```

I'm on 22.05, but the service's code hasn't been updated since 2021 so it's broken on unstable too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183097
