From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Thu, 17 Feb 2022 06:52:25 +0000
Message-ID: <159973.c1042628874@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#issuecomment-1042628874
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, going back to a non-patched git version, I did rebuild nixos (again with boot and not switch parameter), rebooted the machine and checked the status:

```
[root@freshNixos:~]# systemctl status vaultwarden.service 
● vaultwarden.service
     Loaded: loaded (/etc/systemd/system/vaultwarden.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2022-02-17 07:37:30 CET; 31s ago
   Main PID: 983 (vaultwarden)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 8 (limit: 4686)
     Memory: 13.7M
        CPU: 318ms
     CGroup: /system.slice/vaultwarden.service
             └─983 /nix/store/vc7nfcy8i1lbxfg50hk3bwy1fr1m1nnm-vaultwarden-1.24.0/bin/vaultwarden

Feb 17 07:37:31 freshNixos vaultwarden[983]: Running migration 20201209173101
Feb 17 07:37:31 freshNixos vaultwarden[983]: Running migration 20210311190243
Feb 17 07:37:31 freshNixos vaultwarden[983]: Running migration 20210315163412
Feb 17 07:37:31 freshNixos vaultwarden[983]: Running migration 20210430233251
Feb 17 07:37:31 freshNixos vaultwarden[983]: Running migration 20210511205202
Feb 17 07:37:31 freshNixos vaultwarden[983]: Running migration 20210701203140
Feb 17 07:37:31 freshNixos vaultwarden[983]: Running migration 20210830193501
Feb 17 07:37:31 freshNixos vaultwarden[983]: Running migration 20211024164321
Feb 17 07:37:31 freshNixos vaultwarden[983]: Running migration 20220117234911
Feb 17 07:37:31 freshNixos vaultwarden[983]: [2022-02-17 07:37:31.056][start][INFO] Rocket has launched from http://0.0.0.0:8222
```

Still using:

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

Now checking the permissions of the folders gives:
```
drwxr-xr-x   9 root root   12 Feb 17 07:37 var
drwxr-xr-x  8 root root   8 Feb 17 07:37 lib
drwxr-xr-x 3 vaultwarden vaultwarden  8 Feb 17 07:37 bitwarden_rs
stat bitwarden_rs/
  File: bitwarden_rs/
  Size: 8               Blocks: 17         IO Block: 131072 directory
Device: 0,26    Inode: 229540      Links: 3
Access: (0755/drwxr-xr-x)  Uid: (  997/vaultwarden)   Gid: (  995/vaultwarden)
Access: 2022-02-17 07:37:30.586357451 +0100
Modify: 2022-02-17 07:37:31.038131454 +0100
Change: 2022-02-17 07:37:31.038131454 +0100
 Birth: 2022-02-17 07:37:30.586357451 +0100
```

Then I rebuilt again with the git version and the applied patch. After reboot, it shows:

```
systemctl status vaultwarden.service 
● vaultwarden.service
     Loaded: loaded (/etc/systemd/system/vaultwarden.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2022-02-17 07:41:55 CET; 20s ago
   Main PID: 983 (vaultwarden)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 8 (limit: 4686)
     Memory: 12.8M
        CPU: 146ms
     CGroup: /system.slice/vaultwarden.service
             └─983 /nix/store/vc7nfcy8i1lbxfg50hk3bwy1fr1m1nnm-vaultwarden-1.24.0/bin/vaultwarden

Feb 17 07:41:55 freshNixos vaultwarden[983]: |--------------------------------------------------------------------|
Feb 17 07:41:55 freshNixos vaultwarden[983]: | This is an *unofficial* Bitwarden implementation, DO NOT use the   |
Feb 17 07:41:55 freshNixos vaultwarden[983]: | official channels to report bugs/features, regardless of client.   |
Feb 17 07:41:55 freshNixos vaultwarden[983]: | Send usage/configuration questions or feature requests to:         |
Feb 17 07:41:55 freshNixos vaultwarden[983]: |   https://vaultwarden.discourse.group/                             |
Feb 17 07:41:55 freshNixos vaultwarden[983]: | Report suspected bugs/issues in the software itself at:            |
Feb 17 07:41:55 freshNixos vaultwarden[983]: |   https://github.com/dani-garcia/vaultwarden/issues/new            |
Feb 17 07:41:55 freshNixos vaultwarden[983]: \--------------------------------------------------------------------/
Feb 17 07:41:55 freshNixos vaultwarden[983]: [INFO] No .env file found.
Feb 17 07:41:56 freshNixos vaultwarden[983]: [2022-02-17 07:41:56.090][start][INFO] Rocket has launched from http://0.0.0.0:8222
```

So that works now also. But there still seems to be an issue if the folder needs to be created with the patch applied.

I then stopped the vaultwarden service, did `cp -a /var/lib/bitwarden_rs /`, changed path in my nixos config to /bitwarden_rs and rebuild with the patch.

```    services.vaultwarden = {
        enable = true;
        dbBackend = "sqlite";
#        backupDir = "/data/bitwarden/backup";
        config = {
            domain = "https://bw.sjau.ch:443";
            signupsAllowed = true;
            # The rocketPort option should match the value of the port in the reverse-proxy
            rocketPort = 8222;
#            dataFolder = "/data/bitwarden/data";
            dataFolder = "/bitwarden_rs";
#            databaseUrl = "/data/bitwarden/data/db.sqlite3";
        };
        # The environment file contiains secrets and is stored in pass
#        environmentFile = "/data/bitwarden/envfile";
    };
```

After reboot checking the status:

```
[root@freshNixos:~]# systemctl status vaultwarden.service 
● vaultwarden.service
     Loaded: loaded (/etc/systemd/system/vaultwarden.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2022-02-17 07:45:53 CET; 17s ago
   Main PID: 982 (vaultwarden)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 8 (limit: 4686)
     Memory: 12.8M
        CPU: 152ms
     CGroup: /system.slice/vaultwarden.service
             └─982 /nix/store/vc7nfcy8i1lbxfg50hk3bwy1fr1m1nnm-vaultwarden-1.24.0/bin/vaultwarden

Feb 17 07:45:53 freshNixos vaultwarden[982]: |--------------------------------------------------------------------|
Feb 17 07:45:53 freshNixos vaultwarden[982]: | This is an *unofficial* Bitwarden implementation, DO NOT use the   |
Feb 17 07:45:53 freshNixos vaultwarden[982]: | official channels to report bugs/features, regardless of client.   |
Feb 17 07:45:53 freshNixos vaultwarden[982]: | Send usage/configuration questions or feature requests to:         |
Feb 17 07:45:53 freshNixos vaultwarden[982]: |   https://vaultwarden.discourse.group/                             |
Feb 17 07:45:53 freshNixos vaultwarden[982]: | Report suspected bugs/issues in the software itself at:            |
Feb 17 07:45:53 freshNixos vaultwarden[982]: |   https://github.com/dani-garcia/vaultwarden/issues/new            |
Feb 17 07:45:53 freshNixos vaultwarden[982]: \--------------------------------------------------------------------/
Feb 17 07:45:53 freshNixos vaultwarden[982]: [INFO] No .env file found.
Feb 17 07:45:54 freshNixos vaultwarden[982]: [2022-02-17 07:45:54.101][start][INFO] Rocket has launched from http://0.0.0.0:8222
```

I then removed the `/var/lib/bitwarden_rs` folder and rebooted and it still works.

Next I did create the `/data/bitwarden_rs` folder, updated the nixos config to that, stopped the service, rebuilt nixos (with patch) and rebooted:

```
[root@freshNixos:/]# stat bitwarden_rs/
  File: bitwarden_rs/
  Size: 8               Blocks: 17         IO Block: 512    directory
Device: 0,26    Inode: 229707      Links: 3
Access: (0755/drwxr-xr-x)  Uid: (  997/vaultwarden)   Gid: (  995/vaultwarden)
Access: 2022-02-17 07:37:30.586357451 +0100
Modify: 2022-02-17 07:37:31.038131454 +0100
Change: 2022-02-17 07:43:33.205468928 +0100
 Birth: 2022-02-17 07:43:33.202468923 +0100

[root@freshNixos:/]# mkdir /data/bitwarden_rs
[root@freshNixos:/]# chown vaultwarden:vaultwarden /data/bitwarden_rs
[root@freshNixos:/]# cd /data
[root@freshNixos:/data]# stat bitwarden_rs
  File: bitwarden_rs
  Size: 2               Blocks: 1          IO Block: 131072 directory
Device: 0,26    Inode: 229699      Links: 2
Access: (0755/drwxr-xr-x)  Uid: (  997/vaultwarden)   Gid: (  995/vaultwarden)
Access: 2022-02-17 07:49:11.375446415 +0100
Modify: 2022-02-17 07:49:11.375446415 +0100
Change: 2022-02-17 07:49:24.368518774 +0100
 Birth: 2022-02-17 07:49:11.375446415 +0100
```

Despite folders having same permissions, it fails:

```
[root@freshNixos:~]# systemctl status vaultwarden.service 
× vaultwarden.service
     Loaded: loaded (/etc/systemd/system/vaultwarden.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Thu 2022-02-17 07:51:54 CET; 18s ago
    Process: 981 ExecStart=/nix/store/vc7nfcy8i1lbxfg50hk3bwy1fr1m1nnm-vaultwarden-1.24.0/bin/vaultwarden (code=exited, status=1/FAILURE)
   Main PID: 981 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 307ms

Feb 17 07:51:54 freshNixos vaultwarden[981]: | official channels to report bugs/features, regardless of client.   |
Feb 17 07:51:54 freshNixos vaultwarden[981]: | Send usage/configuration questions or feature requests to:         |
Feb 17 07:51:54 freshNixos vaultwarden[981]: |   https://vaultwarden.discourse.group/                             |
Feb 17 07:51:54 freshNixos vaultwarden[981]: | Report suspected bugs/issues in the software itself at:            |
Feb 17 07:51:54 freshNixos vaultwarden[981]: |   https://github.com/dani-garcia/vaultwarden/issues/new            |
Feb 17 07:51:54 freshNixos vaultwarden[981]: \--------------------------------------------------------------------/
Feb 17 07:51:54 freshNixos vaultwarden[981]: [INFO] No .env file found.
Feb 17 07:51:54 freshNixos vaultwarden[981]: [2022-02-17 07:51:54.806][vaultwarden][ERROR] Error creating keys, exiting...
Feb 17 07:51:54 freshNixos systemd[1]: vaultwarden.service: Main process exited, code=exited, status=1/FAILURE
Feb 17 07:51:54 freshNixos systemd[1]: vaultwarden.service: Failed with result 'exit-code'.
```
