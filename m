From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freshrss installation is not working
Date: Sun, 25 Dec 2022 20:23:38 +0000
Message-ID: <207728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207728
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi first sorry for not using the template the correct way, i hope its okay.
At the moment i try to install an freshrss instance on my system.
i have an first installed 22.05 and updated to 22.11 nixos system.
beside of there is no manual how to install it and what are pre requirements i have to need, here is my configuration file:
```
{ config, pkgs, ... }:

{
  services.freshrss = {
    enable = true;
    package = pkgs.freshrss;
    language = "en";
    defaultUser = "picard";
    passwordFile = "/run/secrets/freshrss";
    dataDir = "/var/lib/freshrss";
    baseUrl = "https://freshrss.localhost";
    virtualHost = "freshrss";
    database = {
      user = "spock";
      port = 3306;
      name = "freshrss";
      host = "localhost";
      tableprefix = "freshrss";
#      passFile = "/run/secrets/freshrss";
      type = "pgsql";
    };
  };
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql;
    dataDir = "/mnt/postgresql1/";
    ensureDatabases = [ "freshrss" ];
    ensureUsers = [
      {
        name = "freshrss";
        ensurePermissions = {
          "DATABASE freshrss" = "ALL PRIVILEGES";
        };
      }
      {
        name = "superuser";
        ensurePermissions = {
          "ALL TABLES IN SCHEMA public" = "ALL PRIVILEGES";
        };
      }
    ];
    port = 3306;
  };
}
```

I have the following problem at the moment:
When i use the default dataDir directory (the one whos standing in the config atm) than freshrss can create the needed files and directorys but the systemd fails with the following error:
![freshrss_setup_fail](https://user-images.githubusercontent.com/52142054/209480745-ea096d31-d593-4fa8-b3cb-6a9c98e6018f.png)
and i dont come further anymore.

But when i use an complete other dataDir like "/mnt/freshrss/" (what i want to do) than i get the following systemd error:
![freshrss_setup_fail2](https://user-images.githubusercontent.com/52142054/209480914-0873b09c-a9ea-49a1-93f6-98f396e51a70.png)
the service is still not working (with the same error) even when i create the /mnt/freshrss/ folder and even when i give the folder 777 permission and give it the freshrss user and group.
![freshrss_setup_fail3](https://user-images.githubusercontent.com/52142054/209480987-2f8782bb-e601-4908-a821-dab775e8c2e3.png)

### Notify maintainers
@Stunkymonkey 

### Metadata
```console
[root@NCC-1031:/mnt]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 22.11 (Raccoon), 22.11.1105.9898811c658`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207728
