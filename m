From: "Thunderbottom" <Thunderbottom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-setup: free() Invalid Pointer
Date: Sat, 02 Jan 2021 21:01:55 +0000
Message-ID: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262
X-GitHub-Login: Thunderbottom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

Trying to set up `pkgs.nextcloud20` on a NixOS server using NixOps: `nixops deploy`, fails with the error:
```
Jan 02 20:34:02 apollo nextcloud-setup-start[5540]: free(): invalid pointer
Jan 02 20:34:03 apollo nextcloud-setup-start[5464]: /nix/store/r135gyhyak3im4zfw7y7pxir4nl82rzl-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start: line 29:  5540 Aborted                 (core dumped) /nix/store/fl8i6y94cr7skkr1fkg54750zn78v5pg-nextcloud-occ/bin/nextcloud-occ maintenance:install --admin-pass "$(<"/run/keys/nextcloud-admin")" --admin-user "admin" --data-dir "/var/lib/nextcloud/data" --database "pgsql" --database-host "/run/postgresql" --database-name "nextcloud" --database-pass "$(<"/run/keys/nextcloud-postgres")" --database-user "nextcloud"
```
### To Reproduce
Steps to reproduce the behavior:
1. Create a nextcloud.nix configuration with the following content:
```nix
{ config, pkgs, lib, ... }:

let
  nextcloud-db-keyfile = "nextcloud-postgres"; # deployment.keys for db password
in {
  services.nextcloud = {
    enable = true;
    hostName = "fqdn.name";  # replace with an actual FQDN
    https = true;
    maxUploadSize = "1G";
    package = pkgs.nextcloud20;

    autoUpdateApps = {
      enable = true;
      startAt = "05:00:00";
    };

    config = {
      adminuser = "admin";
      adminpassFile = "/run/keys/nextcloud-admin";
      dbtype = "pgsql";
      dbuser = "nextcloud";
      dbhost = "/run/postgresql";
      dbname = "nextcloud";
      dbpassFile = "/run/keys/${nextcloud-db-keyfile}";
      overwriteProtocol = "https";
    };
  };

  services.postgresql = {
    enable = true;
    ensureDatabases = [ "nextcloud" ];
    ensureUsers = [
      {
        name = "nextcloud";
        ensurePermissions."DATABASE nextcloud" = "ALL PRIVILEGES";
      }
    ];
  };

  services.nginx = {
    virtualHosts."fqdn.name" = {
      enableACME = true;
      forceSSL = true;
    };
  };

  systemd.services."nextcloud-setup" = {
    after = [  "nextcloud-admin-key.service" "${nextcloud-db-keyfile}-key.service" "postgres.service" ];
    wants = [  "nextcloud-admin-key.service" "${nextcloud-db-keyfile}-key.service" "postgres.service" ];
  };

  users.users.nextcloud.extraGroups = [ "keys" ];
}
```
2. Run `nixops deploy`
3. Watch it fail with the following error:
```
● nextcloud-setup.service
      Loaded: loaded (/nix/store/ma6q9s6bcwcygqn4w907iq4bisivb496-unit-nextcloud-setup.service/nextcloud-setup.service; enabled; vendor preset: enabled)
      Active: failed (Result: exit-code) since Sat 2021-01-02 20:34:03 UTC; 1s ago
     Process: 5464 ExecStart=/nix/store/r135gyhyak3im4zfw7y7pxir4nl82rzl-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=134)
    Main PID: 5464 (code=exited, status=134)
          IP: 0B in, 0B out
         CPU: 125ms

Jan 02 20:34:02 apollo systemd[1]: Starting nextcloud-setup.service...
Jan 02 20:34:02 apollo nextcloud-setup-start[5540]: free(): invalid pointer
Jan 02 20:34:03 apollo nextcloud-setup-start[5464]: /nix/store/r135gyhyak3im4zfw7y7pxir4nl82rzl-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start: line 29:  5540 Aborted                 (core dumped) /nix/store/fl8i6y94cr7skkr1fkg54750zn78v5pg-nextcloud-occ/bin/nextcloud-occ maintenance:install --admin-pass "$(<"/run/keys/nextcloud-admin")" --admin-user "admin" --data-dir "/var/lib/nextcloud/data" --database "pgsql" --database-host "/run/postgresql" --database-name "nextcloud" --database-pass "$(<"/run/keys/nextcloud-postgres")" --database-user "nextcloud"
Jan 02 20:34:03 apollo systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=134/n/a
Jan 02 20:34:03 apollo systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Jan 02 20:34:03 apollo systemd[1]: Failed to start nextcloud-setup.service.
```
**Expected behavior**
Nextcloud (in current context, `pkgs.nextcloud20`) should be installed.

**Additional context**
Don't know if this is relevant, but both my server and my host system are `amd64` machines.

**Notify maintainers**
@schneefux
@bachp
@globin
@fpletz
@Ma27

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Host System:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2405.e065200fc90 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"home-manager-20.09, nixos-20.09.2405.e065200fc90, nixos-hardware, nixos-unstable-21.03pre260232.733e537a8ad, nixpkgs-unstable-21.03pre260775.2080afd0399"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
NixOps Server:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2405.e065200fc90 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.1889.58f9c4c7d3a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108262
