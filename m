From: "errornoentity" <errornoentity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plex: Permission issues if dataDir owner is somehow changed (impermanence in this case)
Date: Fri, 14 Jul 2023 07:42:21 +0000
Message-ID: <243424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243424
X-GitHub-Login: errornoentity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Plex does not take ownership of its directory if it has been changed leading to permission issues
```
Jul 13 21:55:36 heaven systemd[1]: Started Plex Media Server.
Jul 13 21:55:36 heaven plexmediaserver[4018]: Copying base database file to: /var/lib/plex/.skeleton/com.plexapp.plugins.library.db
Jul 13 21:55:36 heaven plexmediaserver[4022]: mkdir: cannot create directory ‘/var/lib/plex/.skeleton’: Permission denied
Jul 13 21:55:36 heaven systemd[1]: plex.service: Main process exited, code=exited, status=1/FAILURE
Jul 13 21:55:36 heaven systemd[1]: plex.service: Failed with result 'exit-code'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable plex service `services.plex.enable`
2. Rebuild system, see /var/lib/plex generated with plex:plex perms, service starts fine
3. Add /var/lib/plex to persistence 
```
  environment.persistence = {
    "/persist" = {
      directories = [
        "/var/lib/plex"
      ];
    };
  }; 
```
4. Rebuild system, see /var/lib/plex & /persist/var/lib/plex have root:root perms, service is still running(idk if it actually works, untested) but restarting it results in a fail because it does not have permission to create directory /var/lib/plex/.skeleton

### Expected behavior
Plex service should take ownership of /var/lib/plex and successfully start

### Screenshots
1. File structure when directories are not persisted
![image](https://github.com/NixOS/nixpkgs/assets/112933604/06ad4519-ad2a-46e8-b5b4-50c064a2ce91)
![image](https://github.com/NixOS/nixpkgs/assets/112933604/1e1cf073-2c35-4eee-a236-71e02ebee40a)
2. After adding persistence, all folder ownership is changed to root:root and I believe all files inside of them are deleted? Not sure if the file deletion is intended behavior from impermanence. At the bottom you can see /var/lib/plex/.skeleton and /var/lib/plex/'Plex Media Server" are gone.
![image](https://github.com/NixOS/nixpkgs/assets/112933604/410c8817-402c-4e8b-ac67-fc17996d95c1)
3. Rebuilding the system a second time has some of the services take ownership of their respective directories (ACME is not working at this point because it has no permissions to create directory acme/acme-challenges)
Radarr/Sonarr/Lidarr etc also take ownership of their directories but their dataDirs are a couple directories deep so not shown here.
![image](https://github.com/NixOS/nixpkgs/assets/112933604/c17099de-a767-43a4-b2aa-49b4a920b31b)
5. Rebooting after the second rebuild has 2 more services take ownership of their directory, transmission and ACME. ACME is now working since it has perms to create the needed directory.
![image](https://github.com/NixOS/nixpkgs/assets/112933604/ef141970-d9a6-4817-aad9-67bccf944326)


### Additional context
This would be averted by just moving the files into /persist before adding persistence but I'm not sure if that's a good way to go about it? Maybe this is what you're supposed to do but I've never done it like this. Would be a pain if you had to do this a bunch when installing a system from a flake. 

Adding this code to the module has plex's directory ownership changed back to plex:plex on rebuild. I don't know exactly what this code does, or if this is the best way to do it, or if changing the ownership back automatically is even a good idea in the first place. So I don't want to push the code myself since I really have no idea what I'm doing.
```
  config = mkIf cfg.enable {
    # Copied from *arr modules (readarr/sonarr/radarr/etc) to change ownership
    # of dataDir directory to defined user:group if it was changed for whatever reason
    systemd.tmpfiles.rules = [
      "d '${cfg.dataDir}' 0755 ${cfg.user} ${cfg.group} - -"
    ];
```
### Notify maintainers
@afreakk 
@andrew-d 
### Metadata
```
noel@heaven ~/snowflake (master)> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.11 (Tapir), 23.11.20230712.2de8efe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3j9garb3574mxikwbi6zn594j8mjd19s-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243424
