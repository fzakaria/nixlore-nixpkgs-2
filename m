From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nexcloud in vhost root and ACME don't work together
Date: Sat, 13 Feb 2021 19:06:25 +0000
Message-ID: <113027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113027
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have a nextcloud installation in the vhost root:  https://sub.domain.tld which would redirect to https://sub.domain.tld/login for the NextCloud login. Also I enabled in the nginx settings that a SSL certifcate with the acme service should be used. However, no certificate can be issued - acme claims that it gets 404.

**To Reproduce**
Steps to reproduce the behavior:
1. Add nextcloud and acme configuration to your configuration nix. E.g.

```
    security.acme = {
        acceptTerms = true;
        email = "user@domain.tld";
        server = "https://acme-staging-v02.api.letsencrypt.org/directory";
        preliminarySelfsigned = true;
    };

    # Enable NextCloud
    services.nextcloud = {
        enable = true;
        package = pkgs.nextcloud20;
        home = "/data/nextcloud";
        hostName = "sub.domain.tld";
        https = true;
        logLevel = 2; # between 0 (Debug) and 4 (Fatal)
        autoUpdateApps = {
            enable = true;
            startAt = "03:00:00";
        };
        config = {
            overwriteProtocol = "https";
            dbtype = "pgsql";
            dbuser = "nextcloud";
            dbhost = "/run/postgresql"; # nextcloud will add /.s.PGSQL.5432 by itself
            dbname = "nextcloud";
            dbpassFile = "/data/nextcloud/dbpass";
            adminpassFile = "/data/nextcloud/adminpass";
            adminuser = "admin";
        };            
    };

    # Enable Nginx
    services.nginx = {
        enable = true;
        recommendedGzipSettings = true;
        recommendedOptimisation = true;
        recommendedProxySettings = true;
        recommendedTlsSettings = true;
        sslCiphers = "AES256+EECDH:AES256+EDH:!aNULL";
        virtualHosts = {
            "sub.domain.tld" = {
                addSSL = true;
#                forceSSL = false;
                enableACME = true;
                locations."~ \.php$".extraConfig = ''
                    fastcgi_pass  unix:${config.services.phpfpm.pools.mypool.socket};
                    fastcgi_index index.php;
                '';
            };
        };
    };

    # Enable PostgreSQL
    services.postgresql = {
        enable = true;
        dataDir = "/data/postgres";
        ensureDatabases = [ "nextcloud" ];
        ensureUsers = [
            {   name = "nextcloud";
                ensurePermissions."DATABASE nextcloud" = "ALL PRIVILEGES";
            }
        ];
    };

    # Run PostGres before NextCloud
    systemd.services."nextcloud-setup" = {
        requires = ["postgresql.service"];
        after = ["postgresql.service"];
    };
```
2. This will generate a nginx config that contains:

```
       location ~ ^/(?:\.|autotest|occ|issue|indie|db_|console) {
           return 404;
        }
```
3. The first part of that configuration snippet `\.` also matches for the `.well-known/acme-challenge` folder and hence a 404 is returned.

**Expected behavior**
Having SSL cert issued by Let's Encrypt.

**Notify maintainers**
@schneefux @bachp @globin @fpletz @ma27 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.96, NixOS, 21.03pre269515.ff65ba7a2bc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre269515.ff65ba7a2bc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113027
