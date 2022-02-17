From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Thu, 17 Feb 2022 06:35:02 +0000
Message-ID: <159973.c1042620352@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#issuecomment-1042620352
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tried again.

As you know I did set the data path to `/data/bitwarden/data`. At the same time I did delete the `/var/lib/bitwaden_rs` folder.

Now I changed the configuration back to:

```
    services.vaultwarden = {
        enable = true;
        dbBackend = "sqlite";
#        backupDir = "/data/bitwarden/backup";
        config = {
            domain = "https://bw.sjau.ch:443";
            signupsAllowed = true;
            # The rocketPort option should match the value of the port in the reverse-proxy
            rocketPort = 8222;
#            dataFolder = "/data/bitwarden/data";
#            databaseUrl = "/data/bitwarden/data/db.sqlite3";
        };
        # The environment file contiains secrets and is stored in pass
#        environmentFile = "/data/bitwarden/envfile";
    };
```

However, it will not auto-create the bitwarden_rs folder now:

```
 systemctl status vaultwarden.service 
× vaultwarden.service
     Loaded: loaded (/etc/systemd/system/vaultwarden.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Thu 2022-02-17 07:20:23 CET; 22s ago
    Process: 980 ExecStart=/nix/store/vc7nfcy8i1lbxfg50hk3bwy1fr1m1nnm-vaultwarden-1.24.0/bin/vaultwarden (code=exited, status=1/FAILURE)
   Main PID: 980 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 118ms

Feb 17 07:20:23 freshNixos vaultwarden[980]: | Send usage/configuration questions or feature requests to:         |
Feb 17 07:20:23 freshNixos vaultwarden[980]: |   https://vaultwarden.discourse.group/                             |
Feb 17 07:20:23 freshNixos vaultwarden[980]: | Report suspected bugs/issues in the software itself at:            |
Feb 17 07:20:23 freshNixos vaultwarden[980]: |   https://github.com/dani-garcia/vaultwarden/issues/new            |
Feb 17 07:20:23 freshNixos vaultwarden[980]: \--------------------------------------------------------------------/
Feb 17 07:20:23 freshNixos vaultwarden[980]: [INFO] No .env file found.
Feb 17 07:20:23 freshNixos vaultwarden[980]: [2022-02-17 07:20:23.752][vaultwarden][ERROR] Data folder '/var/lib/bitwarden_rs' doesn't exist.
Feb 17 07:20:23 freshNixos vaultwarden[980]: [2022-02-17 07:20:23.754][vaultwarden][ERROR] Create the data folder and try again.
Feb 17 07:20:23 freshNixos systemd[1]: vaultwarden.service: Main process exited, code=exited, status=1/FAILURE
Feb 17 07:20:23 freshNixos systemd[1]: vaultwarden.service: Failed with result 'exit-code'.
```

So, I did create now the `/var/lib/bitwarden_rs` folder

```
[root@freshNixos:~]# cd /var
[root@freshNixos:/var]# cd lib
[root@freshNixos:/var/lib]# mkdir bitwarden_rs
[root@freshNixos:/var/lib]# chown vaultwarden:vaultwarden bitwarden_rs/
```
then I restarted vaultwarden:
```
[root@freshNixos:/var/lib]# systemctl restart vaultwarden.service
[root@freshNixos:/var/lib]# systemctl status vaultwarden.service 
× vaultwarden.service
     Loaded: loaded (/etc/systemd/system/vaultwarden.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Thu 2022-02-17 07:22:58 CET; 7s ago
    Process: 1230 ExecStart=/nix/store/vc7nfcy8i1lbxfg50hk3bwy1fr1m1nnm-vaultwarden-1.24.0/bin/vaultwarden (code=exited, status=1/FAILURE)
   Main PID: 1230 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 89ms

Feb 17 07:22:58 freshNixos vaultwarden[1230]: | official channels to report bugs/features, regardless of client.   |
Feb 17 07:22:58 freshNixos vaultwarden[1230]: | Send usage/configuration questions or feature requests to:         |
Feb 17 07:22:58 freshNixos vaultwarden[1230]: |   https://vaultwarden.discourse.group/                             |
Feb 17 07:22:58 freshNixos vaultwarden[1230]: | Report suspected bugs/issues in the software itself at:            |
Feb 17 07:22:58 freshNixos vaultwarden[1230]: |   https://github.com/dani-garcia/vaultwarden/issues/new            |
Feb 17 07:22:58 freshNixos vaultwarden[1230]: \--------------------------------------------------------------------/
Feb 17 07:22:58 freshNixos vaultwarden[1230]: [INFO] No .env file found.
Feb 17 07:22:58 freshNixos vaultwarden[1230]: [2022-02-17 07:22:58.222][vaultwarden][ERROR] Error creating keys, exiting...
Feb 17 07:22:58 freshNixos systemd[1]: vaultwarden.service: Main process exited, code=exited, status=1/FAILURE
Feb 17 07:22:58 freshNixos systemd[1]: vaultwarden.service: Failed with result 'exit-code'.
```
there seems to be quite a  lot of problems.

After that I did remove the created `bitwarden_rs` folder again, remove vaultwarden from Nixos, rebooted and enabled vaultwarden again. I did just run `nixos-rebuild boot -I nixpkgs=/root/nixos-master`, where nixos-master is the git copy with the patch applied. So after reboot it failed again:

```
[root@freshNixos:~]# systemctl status vaultwarden.service 
× vaultwarden.service
     Loaded: loaded (/etc/systemd/system/vaultwarden.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Thu 2022-02-17 07:31:40 CET; 17s ago
    Process: 983 ExecStart=/nix/store/vc7nfcy8i1lbxfg50hk3bwy1fr1m1nnm-vaultwarden-1.24.0/bin/vaultwarden (code=exited, status=1/FAILURE)
   Main PID: 983 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 97ms

Feb 17 07:31:40 freshNixos vaultwarden[983]: | Send usage/configuration questions or feature requests to:         |
Feb 17 07:31:40 freshNixos vaultwarden[983]: |   https://vaultwarden.discourse.group/                             |
Feb 17 07:31:40 freshNixos vaultwarden[983]: | Report suspected bugs/issues in the software itself at:            |
Feb 17 07:31:40 freshNixos vaultwarden[983]: |   https://github.com/dani-garcia/vaultwarden/issues/new            |
Feb 17 07:31:40 freshNixos vaultwarden[983]: \--------------------------------------------------------------------/
Feb 17 07:31:40 freshNixos vaultwarden[983]: [INFO] No .env file found.
Feb 17 07:31:40 freshNixos vaultwarden[983]: [2022-02-17 07:31:40.595][vaultwarden][ERROR] Data folder '/var/lib/bitwarden_rs' doesn't exist.
Feb 17 07:31:40 freshNixos vaultwarden[983]: [2022-02-17 07:31:40.597][vaultwarden][ERROR] Create the data folder and try again.
Feb 17 07:31:40 freshNixos systemd[1]: vaultwarden.service: Main process exited, code=exited, status=1/FAILURE
Feb 17 07:31:40 freshNixos systemd[1]: vaultwarden.service: Failed with result 'exit-code'.
```

So, there's truly something fishy going on. Creating the default folder causes problems. Creating a custom data folder is impossible.
